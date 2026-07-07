<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Pending task submission shown to parent for approval */
class PendingApprovalResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => (string) $this->id,
            'task_id' => (string) $this->id,
            'task_title' => $this->title,
            'points' => $this->points,
            'child_details' => $this->child_submission,
            'status' => $this->status,
            'child' => new ChildResource($this->whenLoaded('child')),
        ];
    }
}
