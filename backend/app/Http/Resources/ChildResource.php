<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class ChildResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'name' => $this->name,
            'username' => $this->username_or_email,
            'avatar_url' => $this->avatar_url,
            'total_points' => $this->total_points,
            'lamp_target_points' => $this->lamp_target_points,
            'is_lamp_on' => $this->is_lamp_on,
        ];
    }
}
