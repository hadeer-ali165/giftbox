<?php

namespace App\Services;

use App\Models\AppNotification;
use App\Models\NotificationReminder;
use App\Models\Task;
use App\Models\User;

class NotificationDispatcherService
{
    public function __construct(private FcmPushService $fcm) {}

    public function notifyParent(
        User $parent,
        User $child,
        string $type,
        string $title,
        string $body,
        bool $schedulePendingReminder = false,
    ): void {
        AppNotification::create([
            'parent_id' => $parent->id,
            'child_id' => $child->id,
            'recipient_user_id' => $parent->id,
            'type' => $type,
            'title' => $title,
            'body' => $body,
        ]);

        if ($schedulePendingReminder) {
            $this->ensureReminder(
                NotificationReminder::TYPE_PARENT_PENDING_APPROVAL,
                $parent->id,
                $parent->id,
                $child->id,
                'تذكير: مهام منتظرة الموافقة',
                "{$child->name} أنجزت مهام ولسه منتظرة موافقتك — راجعيها وافتحي الأباجورة.",
            );
        }
    }

    public function pushToChild(
        User $child,
        string $type,
        string $title,
        string $body,
        ?string $reminderType = null,
    ): void {
        $this->fcm->sendToUser($child->id, $title, $body, [
            'type' => $type,
            'child_id' => (string) $child->id,
        ]);

        if ($reminderType === NotificationReminder::TYPE_CHILD_LAMP_ON) {
            $this->ensureReminder(
                NotificationReminder::TYPE_CHILD_LAMP_ON,
                $child->id,
                $child->parent_id,
                $child->id,
                'تذكير: الأباجورة مفتوحة',
                'الأباجورة لسه مفتوحة — روحي افتحي علبة الهدايا!',
            );
        }
    }

    public function notifyParentLampWaiting(User $parent, User $child, string $title, string $body): void
    {
        AppNotification::create([
            'parent_id' => $parent->id,
            'child_id' => $child->id,
            'recipient_user_id' => $parent->id,
            'type' => 'lamp_waiting',
            'title' => $title,
            'body' => $body,
        ]);

        $this->ensureReminder(
            NotificationReminder::TYPE_PARENT_LAMP_WAITING,
            $parent->id,
            $parent->id,
            $child->id,
            'تذكير: شغّلي الأباجورة',
            "{$child->name} جاهزة — شغّلي الأباجورة عشان تفتح علبة الهدايا.",
        );
    }

    public function resolveParentLampWaiting(User $parent, User $child): void
    {
        $this->resolveReminders(
            NotificationReminder::TYPE_PARENT_LAMP_WAITING,
            $parent->id,
            $child->id,
        );
    }

    public function syncParentPendingReminders(User $parent): void
    {
        foreach ($parent->children as $child) {
            $hasPending = Task::query()
                ->where('parent_id', $parent->id)
                ->where('child_id', $child->id)
                ->where('status', Task::STATUS_PENDING)
                ->exists();

            if ($hasPending) {
                continue;
            }

            $this->resolveReminders(
                NotificationReminder::TYPE_PARENT_PENDING_APPROVAL,
                $parent->id,
                $child->id,
            );
        }
    }

    public function resolveChildLampReminder(User $child): void
    {
        $this->resolveReminders(
            NotificationReminder::TYPE_CHILD_LAMP_ON,
            $child->id,
            $child->id,
        );
    }

    public function resolveReminders(string $type, int $recipientUserId, ?int $childId = null): void
    {
        NotificationReminder::query()
            ->where('type', $type)
            ->where('recipient_user_id', $recipientUserId)
            ->when($childId !== null, fn ($query) => $query->where('child_id', $childId))
            ->whereNull('resolved_at')
            ->update(['resolved_at' => now()]);
    }

    private function ensureReminder(
        string $type,
        int $recipientUserId,
        ?int $parentId,
        ?int $childId,
        string $title,
        string $body,
    ): void {
        $exists = NotificationReminder::query()
            ->where('type', $type)
            ->where('recipient_user_id', $recipientUserId)
            ->when($childId !== null, fn ($query) => $query->where('child_id', $childId))
            ->whereNull('resolved_at')
            ->exists();

        if ($exists) {
            return;
        }

        NotificationReminder::create([
            'recipient_user_id' => $recipientUserId,
            'parent_id' => $parentId,
            'child_id' => $childId,
            'type' => $type,
            'title' => $title,
            'body' => $body,
            'next_reminder_at' => now()->addHours(5),
        ]);
    }
}
