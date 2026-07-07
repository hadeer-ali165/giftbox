<?php

namespace App\Http\Controllers\Api\Parent;

use App\Http\Controllers\Controller;
use App\Http\Resources\ChildResource;
use App\Http\Resources\PendingApprovalResource;
use App\Models\Task;
use App\Models\User;
use App\Services\NotificationDispatcherService;
use App\Services\TaskGroupProgressService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class ApprovalController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();

        $childIds = $parent->children()->pluck('id');

        $pendingTasks = Task::with('child')
            ->where('parent_id', $parent->id)
            ->whereIn('child_id', $childIds)
            ->where('status', Task::STATUS_PENDING)
            ->latest()
            ->get();

        return response()->json([
            'approvals' => PendingApprovalResource::collection($pendingTasks),
        ]);
    }

    public function approve(Request $request, Task $task): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();
        $this->authorizeTask($request, $task);

        if ($task->status !== Task::STATUS_PENDING) {
            return response()->json(['message' => 'Task already processed.'], 422);
        }

        $child = $task->child;
        $previousPoints = $child->total_points;
        $target = $child->lamp_target_points;

        $child->increment('total_points', $task->points);
        $child->refresh();

        $task->update([
            'status' => Task::STATUS_COMPLETED,
            'completed_at' => now(),
        ]);

        $targetReached = $previousPoints < $target
            && $child->total_points >= $target
            && ! $child->is_lamp_on;

        if ($targetReached) {
            try {
                app(NotificationDispatcherService::class)->notifyParentLampWaiting(
                    $parent,
                    $child,
                    'وصلت للهدف!',
                    "{$child->name} وصلت {$target}/{$target}. شغّلي الأباجورة عشان تفتح علبة الهدايا.",
                );
            } catch (\Throwable $e) {
                report($e);
            }
        }

        app(TaskGroupProgressService::class)->checkAfterTaskApproved($task->fresh());
        app(NotificationDispatcherService::class)->syncParentPendingReminders($parent);

        return response()->json([
            'message' => 'Task approved.',
            'target_reached' => $targetReached,
            'points_reset' => false,
            'child' => new ChildResource($child->fresh()),
        ]);
    }

    public function reject(Request $request, Task $task): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();
        $this->authorizeTask($request, $task);

        if ($task->status !== Task::STATUS_PENDING) {
            return response()->json(['message' => 'Task already processed.'], 422);
        }

        $task->update([
            'status' => Task::STATUS_AVAILABLE,
            'child_submission' => null,
        ]);

        app(NotificationDispatcherService::class)->syncParentPendingReminders($parent);

        return response()->json(['message' => 'Task rejected.']);
    }

    private function authorizeTask(Request $request, Task $task): void
    {
        /** @var User $parent */
        $parent = $request->user();
        abort_unless((int) $task->parent_id === (int) $parent->id, 403);
    }
}
