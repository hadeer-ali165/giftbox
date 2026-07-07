<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens, Notifiable;

    public const ROLE_PARENT = 'parent';

    public const ROLE_CHILD = 'child';

    protected $fillable = [
        'name',
        'username_or_email',
        'password',
        'role',
        'parent_id',
        'total_points',
        'avatar_url',
        'lamp_target_points',
        'is_lamp_on',
    ];

    protected $hidden = [
        'password',
        'remember_token',
    ];

    protected function casts(): array
    {
        return [
            'password' => 'hashed',
            'total_points' => 'integer',
            'lamp_target_points' => 'integer',
            'is_lamp_on' => 'boolean',
        ];
    }

    public function isParent(): bool
    {
        return $this->role === self::ROLE_PARENT;
    }

    public function isChild(): bool
    {
        return $this->role === self::ROLE_CHILD;
    }

    public function scopeParents(Builder $query): Builder
    {
        return $query->where('role', self::ROLE_PARENT);
    }

    public function scopeChildren(Builder $query): Builder
    {
        return $query->where('role', self::ROLE_CHILD);
    }

    /** Parent → children */
    public function children(): HasMany
    {
        return $this->hasMany(User::class, 'parent_id')->where('role', self::ROLE_CHILD);
    }

    /** Child → parent */
    public function parent(): BelongsTo
    {
        return $this->belongsTo(User::class, 'parent_id');
    }

    /** Tasks created by this parent */
    public function createdTasks(): HasMany
    {
        return $this->hasMany(Task::class, 'parent_id');
    }

    /** Tasks assigned to this child */
    public function assignedTasks(): HasMany
    {
        return $this->hasMany(Task::class, 'child_id');
    }
}
