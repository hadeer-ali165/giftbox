<?php

namespace App\Http\Controllers\Concerns;

use App\Models\User;
use Illuminate\Http\Request;

trait ResolvesParentChild
{
    protected function resolveChild(Request $request, int $childId): User
    {
        /** @var User $parent */
        $parent = $request->user();

        return $parent->children()->whereKey($childId)->firstOrFail();
    }
}
