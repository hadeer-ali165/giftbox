<?php

namespace App\Services;

use App\Models\DeviceToken;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class FcmPushService
{
    public function isConfigured(): bool
    {
        $credentials = config('services.firebase.credentials');
        $projectId = config('services.firebase.project_id');

        return filled($projectId)
            && filled($credentials)
            && is_readable($credentials);
    }

    public function sendToUser(int $userId, string $title, string $body, array $data = []): void
    {
        $tokens = DeviceToken::query()
            ->where('user_id', $userId)
            ->pluck('token')
            ->all();

        $this->sendToTokens($tokens, $title, $body, $data);
    }

    public function sendToTokens(array $tokens, string $title, string $body, array $data = []): void
    {
        if (! $this->isConfigured() || $tokens === []) {
            return;
        }

        $accessToken = $this->accessToken();
        if ($accessToken === null) {
            return;
        }

        $projectId = config('services.firebase.project_id');

        foreach ($tokens as $token) {
            try {
                $response = Http::withToken($accessToken)->post(
                    "https://fcm.googleapis.com/v1/projects/{$projectId}/messages:send",
                    [
                        'message' => [
                            'token' => $token,
                            'notification' => [
                                'title' => $title,
                                'body' => $body,
                            ],
                            'data' => collect($data)->mapWithKeys(
                                fn ($value, $key) => [(string) $key => (string) $value],
                            )->all(),
                            'android' => [
                                'priority' => 'HIGH',
                                'notification' => [
                                    'channel_id' => 'giftbox_default',
                                ],
                            ],
                        ],
                    ],
                );

                if (! $response->successful()) {
                    Log::warning('FCM send failed', [
                        'status' => $response->status(),
                        'body' => $response->body(),
                    ]);
                }
            } catch (\Throwable $e) {
                Log::warning('FCM send exception', ['error' => $e->getMessage()]);
            }
        }
    }

    private function accessToken(): ?string
    {
        return Cache::remember('giftbox_fcm_access_token', 3300, function () {
            $path = config('services.firebase.credentials');
            $json = json_decode((string) file_get_contents($path), true);

            if (! is_array($json)) {
                return null;
            }

            $now = time();
            $header = $this->base64UrlEncode(json_encode([
                'alg' => 'RS256',
                'typ' => 'JWT',
            ]));
            $payload = $this->base64UrlEncode(json_encode([
                'iss' => $json['client_email'],
                'sub' => $json['client_email'],
                'aud' => 'https://oauth2.googleapis.com/token',
                'iat' => $now,
                'exp' => $now + 3600,
                'scope' => 'https://www.googleapis.com/auth/firebase.messaging',
            ]));
            $unsigned = "{$header}.{$payload}";

            $privateKey = openssl_pkey_get_private($json['private_key']);
            if ($privateKey === false) {
                return null;
            }

            openssl_sign($unsigned, $signature, $privateKey, OPENSSL_ALGO_SHA256);
            $jwt = "{$unsigned}.{$this->base64UrlEncode($signature)}";

            $response = Http::asForm()->post('https://oauth2.googleapis.com/token', [
                'grant_type' => 'urn:ietf:params:oauth:grant-type:jwt-bearer',
                'assertion' => $jwt,
            ]);

            if (! $response->successful()) {
                Log::warning('FCM auth failed', ['body' => $response->body()]);

                return null;
            }

            return $response->json('access_token');
        });
    }

    private function base64UrlEncode(string $value): string
    {
        return rtrim(strtr(base64_encode($value), '+/', '-_'), '=');
    }
}
