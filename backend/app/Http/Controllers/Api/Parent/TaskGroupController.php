<?php

namespace App\Http\Controllers\Api\Parent;

use App\Http\Controllers\Controller;
use App\Http\Resources\ChildGiftPrizeResource;
use App\Http\Resources\TaskGroupResource;
use App\Models\ChildGiftPrize;
use App\Models\Task;
use App\Models\TaskGroup;
use App\Models\TaskGroupGiftSlot;
use App\Models\TaskGroupQuestion;
use App\Models\TaskGroupQuestionOption;
use App\Models\User;
use App\Services\GiftImageService;
use App\Services\NotificationDispatcherService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

class TaskGroupController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();
        $childId = $request->integer('child_id');

        $query = TaskGroup::with(['tasks', 'questions.options', 'giftSlots', 'child'])
            ->where('parent_id', $parent->id);

        if ($childId) {
            $query->where('child_id', $childId);
        }

        $groups = $query->latest()->get();

        return response()->json([
            'task_groups' => TaskGroupResource::collection($groups),
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();

        $data = $request->validate([
            'child_id' => ['required', 'integer', Rule::exists('users', 'id')->where('parent_id', $parent->id)->where('role', User::ROLE_CHILD)],
            'title' => ['required', 'string', 'max:150'],
            'description' => ['nullable', 'string', 'max:500'],
            'tasks' => ['required', 'array', 'min:1'],
            'tasks.*.title' => ['required', 'string', 'max:150'],
            'tasks.*.points' => ['required', 'integer', 'min:1', 'max:100'],
            'tasks.*.type' => ['required', Rule::in(['positive', 'needs_work'])],
            'tasks.*.description' => ['nullable', 'string', 'max:500'],
            'tasks.*.icon_key' => ['nullable', 'string', 'max:50'],
            'questions' => ['required', 'array', 'min:1'],
            'questions.*.question_text' => ['required', 'string', 'max:500'],
            'questions.*.options' => ['required', 'array', 'min:2'],
            'questions.*.options.*.option_text' => ['required', 'string', 'max:200'],
            'questions.*.options.*.is_correct' => ['required', 'boolean'],
            'gift_slots' => ['required', 'array', 'min:2'],
            'gift_slots.*.slot_number' => ['required', 'integer', 'min:1', 'max:20'],
            'gift_slots.*.gift_title' => ['nullable', 'string', 'max:150'],
            'gift_slots.*.gift_description' => ['nullable', 'string', 'max:500'],
            'gift_slots.*.gift_image_base64' => ['nullable', 'string'],
        ]);

        $child = $parent->children()->whereKey($data['child_id'])->firstOrFail();

        foreach ($data['gift_slots'] as $slot) {
            $hasTitle = ! empty(trim($slot['gift_title'] ?? ''));
            $hasImage = ! empty($slot['gift_image_base64'] ?? '');
            if (! $hasTitle && ! $hasImage) {
                return response()->json([
                    'message' => 'Each gift slot needs a name or an image.',
                ], 422);
            }
        }

        foreach ($data['questions'] as $question) {
            $correctCount = collect($question['options'])->where('is_correct', true)->count();
            if ($correctCount !== 1) {
                return response()->json([
                    'message' => 'Each question must have exactly one correct answer.',
                ], 422);
            }
        }

        $imageService = app(GiftImageService::class);

        $group = DB::transaction(function () use ($parent, $child, $data, $imageService) {
            $group = TaskGroup::create([
                'parent_id' => $parent->id,
                'child_id' => $child->id,
                'title' => trim($data['title']),
                'description' => $data['description'] ?? null,
                'status' => TaskGroup::STATUS_ACTIVE,
            ]);

            foreach ($data['tasks'] as $index => $taskData) {
                Task::create([
                    'title' => trim($taskData['title']),
                    'description' => $taskData['description'] ?? null,
                    'points' => $taskData['points'],
                    'type' => $taskData['type'],
                    'status' => Task::STATUS_AVAILABLE,
                    'icon_key' => $taskData['icon_key'] ?? ($taskData['type'] === 'positive' ? 'star' : 'flag'),
                    'child_id' => $child->id,
                    'parent_id' => $parent->id,
                    'task_group_id' => $group->id,
                ]);
            }

            foreach ($data['questions'] as $qIndex => $questionData) {
                $question = TaskGroupQuestion::create([
                    'task_group_id' => $group->id,
                    'question_text' => trim($questionData['question_text']),
                    'sort_order' => $qIndex,
                ]);

                foreach ($questionData['options'] as $oIndex => $optionData) {
                    TaskGroupQuestionOption::create([
                        'question_id' => $question->id,
                        'option_text' => trim($optionData['option_text']),
                        'is_correct' => (bool) $optionData['is_correct'],
                        'sort_order' => $oIndex,
                    ]);
                }
            }

            foreach ($data['gift_slots'] as $slotData) {
                $giftTitle = trim($slotData['gift_title'] ?? '');
                TaskGroupGiftSlot::create([
                    'task_group_id' => $group->id,
                    'slot_number' => $slotData['slot_number'],
                    'gift_title' => $giftTitle,
                    'gift_description' => $slotData['gift_description'] ?? null,
                    'gift_image_url' => $imageService->storeFromBase64(
                        $slotData['gift_image_base64'] ?? null
                    ),
                ]);
            }

            return $group;
        });

        $group->load(['tasks', 'questions.options', 'giftSlots', 'child']);

        $taskCount = $group->tasks->count();
        app(NotificationDispatcherService::class)->pushToChild(
            $child,
            'new_task_group',
            'تحدي جديد!',
            "«{$group->title}» — {$taskCount} ".($taskCount === 1 ? 'مهمة' : 'مهام'),
        );

        return response()->json([
            'message' => 'Task group created.',
            'task_group' => new TaskGroupResource($group),
        ], 201);
    }

    public function giftStore(Request $request): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();
        $childId = $request->integer('child_id');

        $query = ChildGiftPrize::with(['child', 'taskGroup'])
            ->where('parent_id', $parent->id)
            ->latest('selected_at');

        if ($childId) {
            $query->where('child_id', $childId);
        }

        return response()->json([
            'prizes' => ChildGiftPrizeResource::collection($query->get()),
        ]);
    }

    public function destroyGiftPrize(Request $request, ChildGiftPrize $prize): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();
        abort_unless((int) $prize->parent_id === (int) $parent->id, 403);

        $prize->delete();

        return response()->json([
            'message' => 'Gift removed from store.',
        ]);
    }
}
