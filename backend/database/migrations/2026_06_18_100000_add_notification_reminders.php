<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('app_notifications', function (Blueprint $table) {
            $table->foreignId('recipient_user_id')
                ->nullable()
                ->after('child_id')
                ->constrained('users')
                ->cascadeOnDelete();
        });

        DB::table('app_notifications')
            ->whereNull('recipient_user_id')
            ->update(['recipient_user_id' => DB::raw('parent_id')]);

        Schema::create('notification_reminders', function (Blueprint $table) {
            $table->id();
            $table->foreignId('recipient_user_id')->constrained('users')->cascadeOnDelete();
            $table->foreignId('parent_id')->nullable()->constrained('users')->cascadeOnDelete();
            $table->foreignId('child_id')->nullable()->constrained('users')->cascadeOnDelete();
            $table->string('type', 50);
            $table->string('title');
            $table->text('body');
            $table->timestamp('last_sent_at')->nullable();
            $table->timestamp('next_reminder_at');
            $table->timestamp('resolved_at')->nullable();
            $table->timestamps();

            $table->index(['type', 'recipient_user_id', 'resolved_at']);
            $table->index('next_reminder_at');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('notification_reminders');

        Schema::table('app_notifications', function (Blueprint $table) {
            $table->dropConstrainedForeignId('recipient_user_id');
        });
    }
};
