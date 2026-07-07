<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class TaskGroupGiftSlot extends Model
{
    protected $fillable = [
        'task_group_id',
        'slot_number',
        'gift_title',
        'gift_description',
        'gift_image_url',
    ];

    public function taskGroup(): BelongsTo
    {
        return $this->belongsTo(TaskGroup::class, 'task_group_id');
    }
}
