<?php

namespace App\Observers;

use App\Models\AppNotification;
use App\Services\FcmPushService;

class AppNotificationObserver
{
    public function __construct(private FcmPushService $fcm) {}

    public function created(AppNotification $notification): void
    {
        $this->fcm->sendToUser(
            $notification->recipient_user_id ?? $notification->parent_id,
            $notification->title,
            $notification->body,
            [
                'type' => $notification->type,
                'notification_id' => (string) $notification->id,
                'child_id' => (string) $notification->child_id,
            ],
        );
    }
}
