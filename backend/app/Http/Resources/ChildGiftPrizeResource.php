<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class ChildGiftPrizeResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => (string) $this->id,
            'task_group_id' => (string) $this->task_group_id,
            'task_group_title' => $this->taskGroup?->title,
            'child_id' => (string) $this->child_id,
            'child_name' => $this->child?->name,
            'slot_number' => $this->slot_number,
            'gift_title' => $this->gift_title,
            'gift_description' => $this->gift_description,
            'gift_image_url' => $this->gift_image_url,
            'selected_at' => $this->selected_at?->toIso8601String(),
        ];
    }
}
