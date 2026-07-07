<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Task extends Model
{
    public const TYPE_POSITIVE = 'positive';

    public const TYPE_NEEDS_WORK = 'needs_work';

    public const STATUS_AVAILABLE = 'available';

    public const STATUS_PENDING = 'pending';

    public const STATUS_COMPLETED = 'completed';

    protected $fillable = [
        'title',
        'description',
        'points',
        'type',
        'status',
        'completed_at',
        'child_submission',
        'icon_key',
        'child_id',
        'parent_id',
        'task_group_id',
    ];

    protected function casts(): array
    {
        return [
            'points' => 'integer',
            'completed_at' => 'datetime',
        ];
    }

    public function child(): BelongsTo
    {
        return $this->belongsTo(User::class, 'child_id');
    }

    public function parent(): BelongsTo
    {
        return $this->belongsTo(User::class, 'parent_id');
    }

    public function taskGroup(): BelongsTo
    {
        return $this->belongsTo(TaskGroup::class, 'task_group_id');
    }
}
