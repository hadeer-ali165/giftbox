<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class TaskGroupQuestionResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => (string) $this->id,
            'question_text' => $this->question_text,
            'sort_order' => $this->sort_order,
            'options' => TaskGroupQuestionOptionResource::collection($this->whenLoaded('options')),
        ];
    }
}
