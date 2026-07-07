<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class TaskGroupQuestionOptionResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        $data = [
            'id' => (string) $this->id,
            'option_text' => $this->option_text,
            'sort_order' => $this->sort_order,
        ];

        if ($request->user()?->isParent()) {
            $data['is_correct'] = $this->is_correct;
        }

        return $data;
    }
}
