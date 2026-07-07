<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $parent = User::updateOrCreate(
            ['username_or_email' => 'parent@giftbox.com'],
            [
                'name' => 'Parent',
                'password' => 'password',
                'role' => User::ROLE_PARENT,
            ],
        );

        User::updateOrCreate(
            ['username_or_email' => 'hadeer'],
            [
                'name' => 'Hadeer',
                'password' => '1234',
                'role' => User::ROLE_CHILD,
                'parent_id' => $parent->id,
                'total_points' => 0,
                'lamp_target_points' => 100,
                'is_lamp_on' => false,
            ],
        );
    }
}
