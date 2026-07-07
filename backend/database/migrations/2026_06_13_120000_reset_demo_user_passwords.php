<?php

use App\Models\User;
use Illuminate\Database\Migrations\Migration;

return new class extends Migration
{
    public function up(): void
    {
        $parent = User::parents()
            ->where('username_or_email', 'parent@giftbox.com')
            ->first();

        if ($parent) {
            $parent->password = 'password';
            $parent->save();
        }

        $child = User::query()
            ->where('role', User::ROLE_CHILD)
            ->where('username_or_email', 'layla')
            ->first();

        if ($child) {
            $child->password = '1234';
            $child->save();
        }
    }

    public function down(): void
    {
        // Demo credentials only; no rollback needed.
    }
};
