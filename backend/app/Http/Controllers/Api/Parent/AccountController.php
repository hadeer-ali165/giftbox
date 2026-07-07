<?php

namespace App\Http\Controllers\Api\Parent;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;

class AccountController extends Controller
{
    public function update(Request $request): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();

        $data = $request->validate([
            'email' => ['sometimes', 'required', 'email', 'max:255'],
            'password' => ['sometimes', 'required', 'string', 'min:6', 'max:255'],
            'current_password' => [
                Rule::requiredIf(
                    $request->filled('email') || $request->filled('password'),
                ),
                'string',
            ],
        ]);

        if ($request->filled('email') || $request->filled('password')) {
            if (! Hash::check($data['current_password'], $parent->password)) {
                throw ValidationException::withMessages([
                    'current_password' => ['Current password is incorrect.'],
                ]);
            }
        }

        if (array_key_exists('email', $data)) {
            $email = strtolower(trim($data['email']));
            $taken = User::parents()
                ->where('username_or_email', $email)
                ->whereKeyNot($parent->id)
                ->exists();

            if ($taken) {
                throw ValidationException::withMessages([
                    'email' => ['This email is already in use.'],
                ]);
            }

            $parent->username_or_email = $email;
        }

        if (! empty($data['password'])) {
            $parent->password = $data['password'];
        }

        $parent->save();

        return response()->json([
            'message' => 'Account updated.',
            'user' => [
                'id' => $parent->id,
                'name' => $parent->name,
                'email' => $parent->username_or_email,
            ],
        ]);
    }
}
