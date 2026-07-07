<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class NotificationReminder extends Model
{
    public const TYPE_PARENT_PENDING_APPROVAL = 'parent_pending_approval';

    public const TYPE_CHILD_LAMP_ON = 'child_lamp_on';

    public const TYPE_PARENT_LAMP_WAITING = 'parent_lamp_waiting';

    protected $fillable = [
        'recipient_user_id',
        'parent_id',
        'child_id',
        'type',
        'title',
        'body',
        'last_sent_at',
        'next_reminder_at',
        'resolved_at',
    ];

    protected function casts(): array
    {
        return [
            'last_sent_at' => 'datetime',
            'next_reminder_at' => 'datetime',
            'resolved_at' => 'datetime',
        ];
    }

    public function recipient(): BelongsTo
    {
        return $this->belongsTo(User::class, 'recipient_user_id');
    }

    public function child(): BelongsTo
    {
        return $this->belongsTo(User::class, 'child_id');
    }
}
