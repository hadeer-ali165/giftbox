<?php

namespace App\Console\Commands;

use App\Models\Task;
use Illuminate\Console\Command;

class PurgeOldCompletedTasks extends Command
{
    protected $signature = 'giftbox:purge-completed-tasks';

    protected $description = 'Delete completed tasks older than one week';

    public function handle(): int
    {
        $cutoff = now()->subWeek();

        $deleted = Task::query()
            ->where('status', Task::STATUS_COMPLETED)
            ->where(function ($query) use ($cutoff) {
                $query->where('completed_at', '<', $cutoff)
                    ->orWhere(function ($fallback) use ($cutoff) {
                        $fallback->whereNull('completed_at')
                            ->where('updated_at', '<', $cutoff);
                    });
            })
            ->delete();

        $this->info("Deleted {$deleted} completed task(s) older than one week.");

        return self::SUCCESS;
    }
}
