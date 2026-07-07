<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('task_groups', function (Blueprint $table) {
            $table->id();
            $table->foreignId('parent_id')->constrained('users')->cascadeOnDelete();
            $table->foreignId('child_id')->constrained('users')->cascadeOnDelete();
            $table->string('title');
            $table->text('description')->nullable();
            $table->enum('status', [
                'active',
                'tasks_completed',
                'quiz_passed',
                'reward_claimed',
            ])->default('active');
            $table->timestamps();
        });

        Schema::table('tasks', function (Blueprint $table) {
            $table->foreignId('task_group_id')->nullable()->after('parent_id')
                ->constrained('task_groups')->nullOnDelete();
        });

        Schema::create('task_group_questions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('task_group_id')->constrained('task_groups')->cascadeOnDelete();
            $table->string('question_text');
            $table->unsignedSmallInteger('sort_order')->default(0);
            $table->timestamps();
        });

        Schema::create('task_group_question_options', function (Blueprint $table) {
            $table->id();
            $table->foreignId('question_id')->constrained('task_group_questions')->cascadeOnDelete();
            $table->string('option_text');
            $table->boolean('is_correct')->default(false);
            $table->unsignedSmallInteger('sort_order')->default(0);
            $table->timestamps();
        });

        Schema::create('task_group_gift_slots', function (Blueprint $table) {
            $table->id();
            $table->foreignId('task_group_id')->constrained('task_groups')->cascadeOnDelete();
            $table->unsignedSmallInteger('slot_number');
            $table->string('gift_title');
            $table->text('gift_description')->nullable();
            $table->timestamps();

            $table->unique(['task_group_id', 'slot_number']);
        });

        Schema::create('child_gift_prizes', function (Blueprint $table) {
            $table->id();
            $table->foreignId('task_group_id')->constrained('task_groups')->cascadeOnDelete();
            $table->foreignId('child_id')->constrained('users')->cascadeOnDelete();
            $table->foreignId('parent_id')->constrained('users')->cascadeOnDelete();
            $table->unsignedSmallInteger('slot_number');
            $table->string('gift_title');
            $table->text('gift_description')->nullable();
            $table->timestamp('selected_at');
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('child_gift_prizes');
        Schema::dropIfExists('task_group_gift_slots');
        Schema::dropIfExists('task_group_question_options');
        Schema::dropIfExists('task_group_questions');
        Schema::table('tasks', function (Blueprint $table) {
            $table->dropConstrainedForeignId('task_group_id');
        });
        Schema::dropIfExists('task_groups');
    }
};
