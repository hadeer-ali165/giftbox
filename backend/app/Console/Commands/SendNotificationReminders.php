<?php

namespace App\Console\Commands;

use App\Models\NotificationReminder;
use App\Models\Task;
use App\Models\User;
use App\Services\FcmPushService;
use Illuminate\Console\Command;

class SendNotificationReminders extends Command
{
    protected $signature = 'giftbox:send-notification-reminders';

    protected $description = 'Send recurring push reminders every 5 hours when actions are still pending';

    public function handle(FcmPushService $fcm): int
    {
        $due = NotificationReminder::query()
            ->whereNull('resolved_at')
            ->where('next_reminder_at', '<=', now())
            ->get();

        foreach ($due as $reminder) {
            if (! $this->stillApplicable($reminder)) {
                $reminder->update(['resolved_at' => now()]);
                continue;
            }

            $fcm->sendToUser(
                $reminder->recipient_user_id,
                $reminder->title,
                $reminder->body,
                [
                    'type' => $reminder->type,
                    'reminder_id' => (string) $reminder->id,
                    'child_id' => (string) ($reminder->child_id ?? ''),
                ],
            );

            $reminder->update([
                'last_sent_at' => now(),
                'next_reminder_at' => now()->addHours(5),
            ]);
        }

        return self::SUCCESS;
    }

    private function stillApplicable(NotificationReminder $reminder): bool
    {
        return match ($reminder->type) {
            NotificationReminder::TYPE_PARENT_PENDING_APPROVAL => Task::query()
                ->where('parent_id', $reminder->parent_id)
                ->where('child_id', $reminder->child_id)
                ->where('status', Task::STATUS_PENDING)
                ->exists(),
            NotificationReminder::TYPE_CHILD_LAMP_ON => User::query()
                ->whereKey($reminder->child_id)
                ->where('is_lamp_on', true)
                ->exists(),
            NotificationReminder::TYPE_PARENT_LAMP_WAITING => User::query()
                ->whereKey($reminder->child_id)
                ->where('is_lamp_on', false)
                ->whereColumn('total_points', '>=', 'lamp_target_points')
                ->exists(),
            default => false,
        };
    }
}
