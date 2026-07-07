<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('task_group_gift_slots', function (Blueprint $table) {
            $table->string('gift_image_url', 500)->nullable()->after('gift_description');
        });

        Schema::table('child_gift_prizes', function (Blueprint $table) {
            $table->string('gift_image_url', 500)->nullable()->after('gift_description');
        });
    }

    public function down(): void
    {
        Schema::table('task_group_gift_slots', function (Blueprint $table) {
            $table->dropColumn('gift_image_url');
        });

        Schema::table('child_gift_prizes', function (Blueprint $table) {
            $table->dropColumn('gift_image_url');
        });
    }
};
