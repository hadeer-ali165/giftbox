<?php

namespace App\Http\Controllers\Api\Child;

use App\Http\Controllers\Controller;
use App\Http\Resources\ChildResource;
use App\Http\Resources\TaskGroupResource;
use App\Http\Resources\TaskResource;
use App\Models\Task;
use App\Models\TaskGroup;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    public function show(Request $request): JsonResponse
    {
        /** @var User $child */
        $child = $request->user();

        $tasks = $child->assignedTasks()->orderBy('id')->get();

        $readyRewards = (! $child->is_lamp_on && $child->total_points >= $child->lamp_target_points)
            ? 1
            : 0;

        $activeGroup = null;
        try {
            $activeGroup = TaskGroup::resolveActiveForChild($child->id);
        } catch (\Throwable $e) {
            report($e);
        }

        return response()->json([
            'child' => new ChildResource($child),
            'tasks' => TaskResource::collection($tasks),
            'completed_tasks_count' => $tasks->where('status', Task::STATUS_COMPLETED)->count(),
            'ready_rewards' => $readyRewards,
            'task_group' => $activeGroup
                ? new TaskGroupResource($activeGroup)
                : null,
        ]);
    }
}
