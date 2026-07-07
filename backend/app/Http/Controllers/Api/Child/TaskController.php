<?php

namespace App\Http\Controllers\Api\Child;

use App\Http\Controllers\Controller;
use App\Http\Resources\TaskResource;
use App\Models\Task;
use App\Models\User;
use App\Services\NotificationDispatcherService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class TaskController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        /** @var User $child */
        $child = $request->user();

        return response()->json([
            'tasks' => TaskResource::collection(
                $child->assignedTasks()->orderBy('id')->get()
            ),
        ]);
    }

    public function submit(Request $request, int $taskId): JsonResponse
    {
        /** @var User $child */
        $child = $request->user();

        $task = $child->assignedTasks()->whereKey($taskId)->firstOrFail();

        if ($task->status !== Task::STATUS_AVAILABLE) {
            return response()->json(['message' => 'Task is not available for submission.'], 422);
        }

        $data = $request->validate([
            'child_details' => ['required', 'string', 'max:2000'],
        ]);

        $task->update([
            'status' => Task::STATUS_PENDING,
            'child_submission' => trim($data['child_details']),
        ]);

        $task->load('parent');
        if ($task->parent !== null) {
            app(NotificationDispatcherService::class)->notifyParent(
                $task->parent,
                $child,
                'task_submitted',
                'مهمة جاهزة للموافقة',
                "{$child->name} أنجزت «{$task->title}» — راجعيها واقبليها عشان تفتحي الأباجورة.",
                schedulePendingReminder: true,
            );
        }

        return response()->json([
            'message' => 'Task submitted for approval.',
            'task' => new TaskResource($task->fresh()),
        ], 201);
    }
}
