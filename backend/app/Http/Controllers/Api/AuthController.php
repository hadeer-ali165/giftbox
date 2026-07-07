<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Resources\ChildResource;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\ValidationException;

class AuthController extends Controller
{
    public function loginParent(Request $request): JsonResponse
    {
        $data = $request->validate([
            'email' => ['required', 'email'],
            'password' => ['required', 'string'],
        ]);

        $user = User::parents()
            ->where('username_or_email', strtolower($data['email']))
            ->first();

        if (! $user || ! $this->passwordMatches($data['password'], $user->password)) {
            throw ValidationException::withMessages([
                'email' => ['Invalid parent credentials.'],
            ]);
        }

        $user->tokens()->delete();
        $token = $user->createToken('parent-token', ['parent'])->plainTextToken;

        return response()->json([
            'token' => $token,
            'token_type' => 'Bearer',
            'role' => 'parent',
            'user' => [
                'id' => $user->id,
                'name' => $user->name,
                'email' => $user->username_or_email,
            ],
        ]);
    }

    public function loginChild(Request $request): JsonResponse
    {
        $data = $request->validate([
            'username' => ['required', 'string'],
            'pin' => ['required', 'string', 'size:4'],
        ]);

        $child = User::query()
            ->where('role', User::ROLE_CHILD)
            ->where('username_or_email', strtolower($data['username']))
            ->first();

        if (! $child || ! $this->passwordMatches($data['pin'], $child->password)) {
            throw ValidationException::withMessages([
                'username' => ['Invalid username or PIN.'],
            ]);
        }

        $child->tokens()->delete();
        $token = $child->createToken('child-token', ['child'])->plainTextToken;

        return response()->json([
            'token' => $token,
            'token_type' => 'Bearer',
            'role' => 'child',
            'child' => new ChildResource($child),
        ]);
    }

    public function logout(Request $request): JsonResponse
    {
        $request->user()->currentAccessToken()?->delete();

        return response()->json(['message' => 'Logged out successfully.']);
    }

    public function me(Request $request): JsonResponse
    {
        /** @var User $user */
        $user = $request->user();

        if ($user->isChild()) {
            return response()->json([
                'role' => 'child',
                'child' => new ChildResource($user),
            ]);
        }

        return response()->json([
            'role' => 'parent',
            'user' => [
                'id' => $user->id,
                'name' => $user->name,
                'email' => $user->username_or_email,
            ],
        ]);
    }

    private function passwordMatches(string $plain, ?string $stored): bool
    {
        if ($stored === null || $stored === '') {
            return false;
        }

        try {
            return Hash::check($plain, $stored);
        } catch (\Throwable) {
            return false;
        }
    }
}
