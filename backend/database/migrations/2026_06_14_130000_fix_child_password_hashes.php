<?php

use App\Models\User;
use Illuminate\Database\Migrations\Migration;

return new class extends Migration
{
    public function up(): void
    {
        $layla = User::query()
            ->where('role', User::ROLE_CHILD)
            ->where('username_or_email', 'layla')
            ->first();

        if ($layla) {
            $layla->password = '1234';
            $layla->save();
        }
    }

    public function down(): void
    {
        // Demo credentials only.
    }
};
