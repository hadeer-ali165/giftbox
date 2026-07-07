<?php

namespace App\Http\Controllers\Api\Child;

use App\Http\Controllers\Controller;
use App\Http\Resources\ChildResource;
use App\Http\Resources\ChildGiftPrizeResource;
use App\Http\Resources\TaskGroupResource;
use App\Models\AppNotification;
use App\Models\ChildGiftPrize;
use App\Models\TaskGroup;
use App\Models\TaskGroupGiftSlot;
use App\Models\TaskGroupQuestion;
use App\Models\User;
use App\Services\NotificationDispatcherService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class TaskGroupController extends Controller
{
    public function active(Request $request): JsonResponse
    {
        /** @var User $child */
        $child = $request->user();

        $group = TaskGroup::resolveActiveForChild($child->id);

        if ($group === null) {
            return response()->json(['task_group' => null]);
        }

        return response()->json([
            'task_group' => new TaskGroupResource($group),
        ]);
    }

    public function show(Request $request, int $groupId): JsonResponse
    {
        /** @var User $child */
        $child = $request->user();

        $group = TaskGroup::with(['tasks', 'questions.options', 'giftSlots'])
            ->where('child_id', $child->id)
            ->whereKey($groupId)
            ->whereIn('status', [
                TaskGroup::STATUS_ACTIVE,
                TaskGroup::STATUS_TASKS_COMPLETED,
                TaskGroup::STATUS_QUIZ_PASSED,
            ])
            ->firstOrFail();

        return response()->json([
            'task_group' => new TaskGroupResource($group),
        ]);
    }

    public function submitQuiz(Request $request, int $groupId): JsonResponse
    {
        /** @var User $child */
        $child = $request->user();

        $group = TaskGroup::with('questions.options')
            ->where('child_id', $child->id)
            ->whereKey($groupId)
            ->firstOrFail();

        if ($group->status === TaskGroup::STATUS_QUIZ_PASSED) {
            $group->load(['giftSlots', 'questions.options', 'tasks']);

            return response()->json([
                'message' => 'Quiz already passed. Pick a gift number.',
                'passed' => true,
                'task_group' => new TaskGroupResource($group),
            ]);
        }

        if ($group->status !== TaskGroup::STATUS_TASKS_COMPLETED) {
            return response()->json(['message' => 'Quiz is not available yet.'], 422);
        }

        $data = $request->validate([
            'answers' => ['required', 'array', 'min:1'],
            'answers.*.question_id' => ['required', 'integer'],
            'answers.*.option_id' => ['required', 'integer'],
        ]);

        $questions = $group->questions->keyBy('id');
        if (count($data['answers']) !== $questions->count()) {
            return response()->json(['message' => 'Please answer all questions.'], 422);
        }

        foreach ($data['answers'] as $answer) {
            /** @var TaskGroupQuestion|null $question */
            $question = $questions->get($answer['question_id']);
            if ($question === null) {
                return response()->json(['message' => 'Invalid question.'], 422);
            }

            $selected = $question->options->firstWhere('id', $answer['option_id']);
            if ($selected === null || ! $selected->is_correct) {
                return response()->json([
                    'message' => 'Some answers are incorrect. Try again.',
                    'passed' => false,
                ], 422);
            }
        }

        $group->update(['status' => TaskGroup::STATUS_QUIZ_PASSED]);
        $group->load(['giftSlots']);

        try {
            AppNotification::create([
                'parent_id' => $group->parent_id,
                'child_id' => $child->id,
                'type' => 'group_quiz_passed',
                'title' => 'Quiz passed!',
                'body' => "{$child->name} passed the quiz for \"{$group->title}\".",
            ]);
        } catch (\Throwable $e) {
            report($e);
        }

        return response()->json([
            'message' => 'Quiz passed! Pick a gift number.',
            'passed' => true,
            'task_group' => new TaskGroupResource($group->fresh(['giftSlots', 'questions.options', 'tasks'])),
        ]);
    }

    public function pickGift(Request $request, int $groupId): JsonResponse
    {
        /** @var User $child */
        $child = $request->user();

        $group = TaskGroup::with('giftSlots')
            ->where('child_id', $child->id)
            ->whereKey($groupId)
            ->firstOrFail();

        if ($group->status !== TaskGroup::STATUS_QUIZ_PASSED) {
            return response()->json(['message' => 'Gift selection is not available.'], 422);
        }

        $data = $request->validate([
            'slot_number' => ['required', 'integer', 'min:1', 'max:20'],
        ]);

        $slot = $group->giftSlots->firstWhere(
            'slot_number',
            (int) $data['slot_number'],
        );
        if ($slot === null) {
            return response()->json(['message' => 'Invalid gift number.'], 422);
        }

        $existingPrize = ChildGiftPrize::where('task_group_id', $group->id)
            ->where('child_id', $child->id)
            ->first();

        if ($existingPrize !== null) {
            $child->refresh();

            return response()->json([
                'message' => 'Gift already selected.',
                'points_reset' => true,
                'child' => new ChildResource($child),
                'prize' => new ChildGiftPrizeResource($existingPrize->load(['taskGroup', 'child'])),
                'gift_title' => $existingPrize->gift_title,
                'gift_description' => $existingPrize->gift_description,
                'gift_image_url' => $existingPrize->gift_image_url,
                'slot_number' => $existingPrize->slot_number,
            ]);
        }

        $prize = ChildGiftPrize::create([
            'task_group_id' => $group->id,
            'child_id' => $child->id,
            'parent_id' => $group->parent_id,
            'slot_number' => $slot->slot_number,
            'gift_title' => $slot->gift_title ?: ('Gift '.$slot->slot_number),
            'gift_description' => $slot->gift_description,
            'gift_image_url' => $slot->gift_image_url,
            'selected_at' => now(),
        ]);

        $group->update(['status' => TaskGroup::STATUS_REWARD_CLAIMED]);

        $child->update([
            'total_points' => 0,
            'is_lamp_on' => false,
        ]);
        $child->refresh();

        app(NotificationDispatcherService::class)->resolveChildLampReminder($child);

        try {
            AppNotification::create([
                'parent_id' => $group->parent_id,
                'child_id' => $child->id,
                'type' => 'gift_selected',
                'title' => 'Gift chosen!',
                'body' => "{$child->name} picked number {$slot->slot_number}: ".($slot->gift_title ?: 'a gift').'. Points reset to 0 for the next group.',
            ]);
        } catch (\Throwable $e) {
            report($e);
        }

        $prize->load(['taskGroup', 'child']);

        return response()->json([
            'message' => 'Gift revealed!',
            'points_reset' => true,
            'child' => new ChildResource($child),
            'prize' => new ChildGiftPrizeResource($prize),
            'gift_title' => $slot->gift_title,
            'gift_description' => $slot->gift_description,
            'gift_image_url' => $slot->gift_image_url,
            'slot_number' => $slot->slot_number,
        ]);
    }

    public function myPrizes(Request $request): JsonResponse
    {
        /** @var User $child */
        $child = $request->user();

        $prizes = ChildGiftPrize::with('taskGroup')
            ->where('child_id', $child->id)
            ->latest('selected_at')
            ->get();

        return response()->json([
            'prizes' => ChildGiftPrizeResource::collection($prizes),
        ]);
    }
}
