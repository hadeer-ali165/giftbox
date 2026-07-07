<?php

namespace App\Http\Controllers\Api\Parent;

use App\Http\Controllers\Controller;
use App\Http\Resources\TaskResource;
use App\Models\Task;
use App\Models\User;
use App\Services\NotificationDispatcherService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class TaskController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();
        $childId = $request->integer('child_id');

        $child = $childId
            ? $parent->children()->whereKey($childId)->firstOrFail()
            : $parent->children()->orderBy('id')->firstOrFail();

        $tasks = Task::where('parent_id', $parent->id)
            ->where('child_id', $child->id)
            ->orderBy('id')
            ->get();

        return response()->json([
            'child' => [
                'id' => $child->id,
                'name' => $child->name,
            ],
            'tasks' => TaskResource::collection($tasks),
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();

        $data = $request->validate([
            'child_id' => ['nullable', 'integer', Rule::exists('users', 'id')->where('parent_id', $parent->id)->where('role', User::ROLE_CHILD)],
            'title' => ['required', 'string', 'max:150'],
            'description' => ['nullable', 'string', 'max:500'],
            'points' => ['required', 'integer', 'min:1', 'max:100'],
            'type' => ['required', Rule::in(['positive', 'needs_work'])],
            'icon_key' => ['nullable', 'string', 'max:50'],
        ]);

        $child = isset($data['child_id'])
            ? $parent->children()->whereKey($data['child_id'])->firstOrFail()
            : $parent->children()->orderBy('id')->firstOrFail();

        $task = Task::create([
            'title' => trim($data['title']),
            'description' => $data['description'] ?? null,
            'points' => $data['points'],
            'type' => $data['type'],
            'status' => Task::STATUS_AVAILABLE,
            'icon_key' => $data['icon_key'] ?? ($data['type'] === 'positive' ? 'star' : 'flag'),
            'child_id' => $child->id,
            'parent_id' => $parent->id,
        ]);

        app(NotificationDispatcherService::class)->pushToChild(
            $child,
            'new_task',
            'مهمة جديدة',
            "«{$task->title}» — {$task->points} نقطة",
        );

        return response()->json([
            'message' => 'Task created.',
            'task' => new TaskResource($task),
        ], 201);
    }

    public function destroy(Request $request, Task $task): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();
        abort_unless((int) $task->parent_id === (int) $parent->id, 403);

        $child = $task->child;

        if ($task->status === Task::STATUS_COMPLETED && $child !== null) {
            $child->update([
                'total_points' => max(0, $child->total_points - $task->points),
            ]);
            $child->refresh();
        }

        $task->delete();

        return response()->json([
            'message' => 'Task deleted.',
            'child' => $child ? [
                'id' => $child->id,
                'total_points' => $child->total_points,
                'lamp_target_points' => $child->lamp_target_points,
                'is_lamp_on' => $child->is_lamp_on,
            ] : null,
        ]);
    }
}
