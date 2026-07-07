<?php

namespace App\Services;

use App\Models\AppNotification;
use App\Models\Task;
use App\Models\TaskGroup;
use App\Services\NotificationDispatcherService;
use Illuminate\Support\Facades\Log;

class TaskGroupProgressService
{
    public function checkAfterTaskApproved(Task $task): void
    {
        if ($task->task_group_id === null) {
            return;
        }

        try {
            $group = TaskGroup::with(['child', 'parent'])->find($task->task_group_id);
            if ($group === null || $group->status !== TaskGroup::STATUS_ACTIVE) {
                return;
            }

            if (! $this->allTasksCompleted($group)) {
                return;
            }

            $group->update(['status' => TaskGroup::STATUS_TASKS_COMPLETED]);

            $child = $group->child;
            $childName = $child?->name ?? 'Child';

            if ($child !== null && $group->parent !== null) {
                app(NotificationDispatcherService::class)->notifyParentLampWaiting(
                    $group->parent,
                    $child,
                    'خلصت المهام!',
                    "{$childName} خلصت كل مهام «{$group->title}». شغّلي الأباجورة عشان تفتح علبة الهدايا.",
                );
            } else {
                AppNotification::create([
                    'parent_id' => $group->parent_id,
                    'child_id' => $group->child_id,
                    'recipient_user_id' => $group->parent_id,
                    'type' => 'group_tasks_completed',
                    'title' => 'خلصت المهام!',
                    'body' => "{$childName} خلصت كل مهام «{$group->title}». شغّلي الأباجورة عشان تفتح علبة الهدايا.",
                ]);
            }
        } catch (\Throwable $e) {
            Log::error('Task group progress check failed: '.$e->getMessage(), [
                'task_id' => $task->id,
                'task_group_id' => $task->task_group_id,
            ]);
        }
    }

    private function allTasksCompleted(TaskGroup $group): bool
    {
        $total = $group->tasks()->count();
        if ($total === 0) {
            return false;
        }

        $completed = $group->tasks()
            ->where('status', Task::STATUS_COMPLETED)
            ->count();

        return $completed === $total;
    }
}
