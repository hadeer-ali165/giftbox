<?php

namespace App\Http\Controllers\Api\Parent;

use App\Http\Controllers\Controller;
use App\Http\Resources\NotificationResource;
use App\Models\AppNotification;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class NotificationController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();

        $notifications = AppNotification::with('child')
            ->where(function ($query) use ($parent) {
                $query->where('recipient_user_id', $parent->id)
                    ->orWhere('parent_id', $parent->id);
            })
            ->latest()
            ->limit(50)
            ->get();

        return response()->json([
            'notifications' => NotificationResource::collection($notifications),
            'unread_count' => $notifications->whereNull('read_at')->count(),
        ]);
    }

    public function markRead(Request $request, int $notificationId): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();

        $notification = AppNotification::query()
            ->where('parent_id', $parent->id)
            ->whereKey($notificationId)
            ->firstOrFail();

        if ($notification->read_at === null) {
            $notification->update(['read_at' => now()]);
        }

        return response()->json(['message' => 'Notification marked as read.']);
    }
}
