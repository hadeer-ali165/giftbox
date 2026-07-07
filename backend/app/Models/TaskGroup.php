<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class TaskGroup extends Model
{
    public const STATUS_ACTIVE = 'active';

    public const STATUS_TASKS_COMPLETED = 'tasks_completed';

    public const STATUS_QUIZ_PASSED = 'quiz_passed';

    public const STATUS_REWARD_CLAIMED = 'reward_claimed';

    protected $fillable = [
        'parent_id',
        'child_id',
        'title',
        'description',
        'status',
    ];

    public function parent(): BelongsTo
    {
        return $this->belongsTo(User::class, 'parent_id');
    }

    public function child(): BelongsTo
    {
        return $this->belongsTo(User::class, 'child_id');
    }

    public function tasks(): HasMany
    {
        return $this->hasMany(Task::class, 'task_group_id');
    }

    public function questions(): HasMany
    {
        return $this->hasMany(TaskGroupQuestion::class, 'task_group_id')->orderBy('sort_order');
    }

    public function giftSlots(): HasMany
    {
        return $this->hasMany(TaskGroupGiftSlot::class, 'task_group_id')->orderBy('slot_number');
    }

    public function giftPrize(): HasMany
    {
        return $this->hasMany(ChildGiftPrize::class, 'task_group_id');
    }

    public function allTasksCompleted(): bool
    {
        $total = $this->tasks()->count();
        if ($total === 0) {
            return false;
        }

        $completed = $this->tasks()
            ->where('status', Task::STATUS_COMPLETED)
            ->count();

        return $completed === $total;
    }

    public static function resolveActiveForChild(int $childId): ?self
    {
        $relations = ['tasks', 'questions.options', 'giftSlots'];

        foreach ([
            self::STATUS_QUIZ_PASSED,
            self::STATUS_TASKS_COMPLETED,
            self::STATUS_ACTIVE,
        ] as $status) {
            $group = self::with($relations)
                ->where('child_id', $childId)
                ->where('status', $status)
                ->latest()
                ->first();

            if ($group !== null) {
                return $group;
            }
        }

        return null;
    }
}
