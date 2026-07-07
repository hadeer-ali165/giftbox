<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class TaskGroupQuestion extends Model
{
    protected $fillable = [
        'task_group_id',
        'question_text',
        'sort_order',
    ];

    public function taskGroup(): BelongsTo
    {
        return $this->belongsTo(TaskGroup::class, 'task_group_id');
    }

    public function options(): HasMany
    {
        return $this->hasMany(TaskGroupQuestionOption::class, 'question_id')->orderBy('sort_order');
    }
}
