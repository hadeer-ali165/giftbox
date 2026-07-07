<?php

namespace App\Http\Controllers\Api\Child;

use App\Http\Controllers\Controller;
use App\Http\Resources\ChildResource;
use App\Services\NotificationDispatcherService;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class LampController extends Controller
{
    public function turnOff(Request $request): JsonResponse
    {
        /** @var User $child */
        $child = $request->user();

    if (! $child->is_lamp_on && ! $request->boolean('reset_cycle')) {
            return response()->json(['message' => 'Lamp is already off.'], 422);
        }

        $updates = ['is_lamp_on' => false];
        if ($request->boolean('reset_cycle')) {
            $updates['total_points'] = 0;
        }

        $child->update($updates);
        $child->refresh();

        app(NotificationDispatcherService::class)->resolveChildLampReminder($child);

        return response()->json([
            'message' => 'Lamp turned off.',
            'points_reset' => $request->boolean('reset_cycle'),
            'child' => new ChildResource($child->fresh()),
        ]);
    }
}
