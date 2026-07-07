<?php

namespace App\Http\Controllers\Api\Parent;

use App\Http\Controllers\Concerns\ResolvesParentChild;
use App\Http\Controllers\Controller;
use App\Http\Resources\ChildResource;
use App\Models\NotificationReminder;
use App\Services\NotificationDispatcherService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class LampController extends Controller
{
    use ResolvesParentChild;

    public function updateSettings(Request $request, int $childId): JsonResponse
    {
        $child = $this->resolveChild($request, $childId);

        $data = $request->validate([
            'lamp_target_points' => ['sometimes', 'integer', 'min:10', 'max:500'],
            'is_lamp_on' => ['sometimes', 'boolean'],
        ]);

        $child->update($data);

        return response()->json([
            'message' => 'Lamp settings updated.',
            'child' => new ChildResource($child->fresh()),
        ]);
    }

    public function toggle(Request $request, int $childId): JsonResponse
    {
        $child = $this->resolveChild($request, $childId);
        $turningOn = ! $child->is_lamp_on;
        $child->update(['is_lamp_on' => ! $child->is_lamp_on]);
        $child->refresh();

        $dispatcher = app(NotificationDispatcherService::class);

        if ($turningOn && $child->is_lamp_on) {
            $dispatcher->pushToChild(
                $child,
                'lamp_on',
                'الأباجورة اتفتحت!',
                'روحي افتحي علبة الهدايا.',
                NotificationReminder::TYPE_CHILD_LAMP_ON,
            );
            $dispatcher->resolveParentLampWaiting($request->user(), $child);
        } elseif (! $turningOn) {
            $dispatcher->resolveChildLampReminder($child);
        }

        return response()->json([
            'child' => new ChildResource($child),
        ]);
    }
}
