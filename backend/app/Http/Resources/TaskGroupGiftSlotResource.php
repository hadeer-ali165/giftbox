<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class TaskGroupGiftSlotResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => (string) $this->id,
            'slot_number' => (int) $this->slot_number,
            'gift_title' => $request->user()?->isParent() ? $this->gift_title : null,
            'gift_description' => $request->user()?->isParent() ? $this->gift_description : null,
            'gift_image_url' => $request->user()?->isParent() ? $this->gift_image_url : null,
        ];
    }
}
