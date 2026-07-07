<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class TaskResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => (string) $this->id,
            'title' => $this->title,
            'description' => $this->description,
            'points' => $this->points,
            'type' => $this->type,
            'status' => $this->status,
            'child_submission' => $this->child_submission,
            'icon_key' => $this->icon_key,
            'child_id' => $this->child_id,
            'parent_id' => $this->parent_id,
            'task_group_id' => $this->task_group_id ? (string) $this->task_group_id : null,
        ];
    }
}
