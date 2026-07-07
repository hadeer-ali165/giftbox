<?php

namespace App\Services;

use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

class GiftImageService
{
    public function storeFromBase64(?string $data): ?string
    {
        if (empty($data)) {
            return null;
        }

        $extension = 'jpg';

        if (preg_match('/^data:image\/(\w+);base64,/', $data, $matches)) {
            $extension = $matches[1] === 'jpeg' ? 'jpg' : $matches[1];
            $data = substr($data, strpos($data, ',') + 1);
        }

        $binary = base64_decode($data, true);
        if ($binary === false) {
            return null;
        }

        $filename = 'gifts/'.Str::uuid().'.'.$extension;
        Storage::disk('public')->put($filename, $binary);

        $path = Storage::disk('public')->url($filename);

        return rtrim(config('app.url'), '/').$path;
    }
}
