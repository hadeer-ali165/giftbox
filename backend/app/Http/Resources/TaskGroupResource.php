<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class TaskGroupResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        $tasks = $this->whenLoaded('tasks');
        $totalTasks = $this->relationLoaded('tasks') ? $this->tasks->count() : null;
        $completedTasks = $this->relationLoaded('tasks')
            ? $this->tasks->where('status', 'completed')->count()
            : null;

        return [
            'id' => (string) $this->id,
            'title' => $this->title,
            'description' => $this->description,
            'status' => $this->status,
            'child_id' => (string) $this->child_id,
            'child_name' => $this->child?->name,
            'tasks' => TaskResource::collection($this->whenLoaded('tasks')),
            'questions' => TaskGroupQuestionResource::collection($this->whenLoaded('questions')),
            'gift_slots' => TaskGroupGiftSlotResource::collection($this->whenLoaded('giftSlots')),
            'total_tasks' => $totalTasks,
            'completed_tasks' => $completedTasks,
            'created_at' => $this->created_at?->toIso8601String(),
        ];
    }
}
