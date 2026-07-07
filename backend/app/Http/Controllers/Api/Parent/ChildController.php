<?php

namespace App\Http\Controllers\Api\Parent;

use App\Http\Controllers\Concerns\ResolvesParentChild;
use App\Http\Controllers\Controller;
use App\Http\Resources\ChildResource;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class ChildController extends Controller
{
    use ResolvesParentChild;

    public function index(Request $request): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();

        return response()->json([
            'children' => ChildResource::collection(
                $parent->children()->orderBy('name')->get()
            ),
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        /** @var User $parent */
        $parent = $request->user();

        $data = $request->validate([
            'name' => ['required', 'string', 'max:100'],
            'username' => ['required', 'string', 'max:50', 'alpha_dash', 'unique:users,username_or_email'],
            'pin' => ['required', 'string', 'size:4'],
            'avatar_url' => ['nullable', 'string', 'max:500'],
        ]);

        $child = User::create([
            'name' => trim($data['name']),
            'username_or_email' => strtolower(trim($data['username'])),
            'password' => $data['pin'],
            'role' => User::ROLE_CHILD,
            'parent_id' => $parent->id,
            'avatar_url' => $data['avatar_url'] ?? null,
        ]);

        return response()->json([
            'message' => 'Child account created.',
            'child' => new ChildResource($child),
        ], 201);
    }

    public function update(Request $request, int $childId): JsonResponse
    {
        $child = $this->resolveChild($request, $childId);

        $data = $request->validate([
            'name' => ['sometimes', 'required', 'string', 'max:100'],
            'username' => ['sometimes', 'required', 'string', 'max:50', 'alpha_dash', Rule::unique('users', 'username_or_email')->ignore($child->id)],
            'pin' => ['sometimes', 'nullable', 'string', 'size:4'],
            'avatar_url' => ['sometimes', 'nullable', 'string', 'max:500'],
        ]);

        if (isset($data['name'])) {
            $child->name = trim($data['name']);
        }

        if (isset($data['username'])) {
            $child->username_or_email = strtolower(trim($data['username']));
        }

        if (! empty($data['pin'] ?? null)) {
            $child->password = $data['pin'];
        }

        if (array_key_exists('avatar_url', $data)) {
            $child->avatar_url = $data['avatar_url'];
        }

        $child->save();

        return response()->json([
            'message' => 'Child account updated.',
            'child' => new ChildResource($child),
        ]);
    }

    public function destroy(Request $request, int $childId): JsonResponse
    {
        $child = $this->resolveChild($request, $childId);
        $child->delete();

        return response()->json([
            'message' => 'Child account deleted.',
        ]);
    }

    public function dashboard(Request $request, int $childId): JsonResponse
    {
        $child = $this->resolveChild($request, $childId);

        return response()->json([
            'child' => new ChildResource($child),
            'completed_tasks_count' => $child->assignedTasks()
                ->where('status', 'completed')
                ->count(),
            'pending_approvals_count' => $child->assignedTasks()
                ->where('status', 'pending')
                ->count(),
        ]);
    }
}
