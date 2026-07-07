# GiftBox Laravel API

REST API for the GiftBox Flutter app.

## Database schema

### `users` (parents + children in one table)

| Column | Description |
|--------|-------------|
| `id` | Primary key |
| `name` | Parent or child name |
| `username_or_email` | Email for parent, username for child |
| `password` | Hashed password (parent) or hashed PIN (child) |
| `role` | `parent` or `child` |
| `parent_id` | `null` for parent, parent's `id` for child |
| `total_points` | Child points total |
| `avatar_url` | Optional child photo URL |
| `lamp_target_points` | Lamp target (child) |
| `is_lamp_on` | Lamp state (child) |

### `tasks`

| Column | Description |
|--------|-------------|
| `id` | Primary key |
| `title` | Task title |
| `description` | Details |
| `points` | Reward points |
| `type` | `positive` or `needs_work` |
| `status` | `available`, `pending`, `completed` |
| `child_submission` | Child's story when pending approval |
| `child_id` | Assigned child (`users.id`) |
| `parent_id` | Parent who created the task |

### Relationships

- **Parent** → `hasMany` children (`users.parent_id`)
- **Parent** → `hasMany` tasks (`tasks.parent_id`)
- **Child** → `belongsTo` parent
- **Child** → `hasMany` assigned tasks (`tasks.child_id`)

Pending approvals = tasks with `status = pending`.

## Quick start

```bash
cd backend
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate:fresh --seed
php artisan serve
```

Base URL: `http://127.0.0.1:8000/api/v1`

## Demo credentials

| Role | Login | Password/PIN |
|------|-------|--------------|
| Parent | parent@giftbox.com | password |
| Child | layla | 1234 |

## Auth

Bearer token via Laravel Sanctum after login.

## Key endpoints

| Method | Endpoint | Role |
|--------|----------|------|
| POST | `/auth/parent/login` | Public |
| POST | `/auth/child/login` | Public |
| GET | `/parent/children` | Parent |
| POST | `/parent/children` | Parent |
| GET/POST | `/parent/tasks` | Parent |
| GET | `/parent/approvals` | Parent |
| POST | `/parent/approvals/{task}/approve` | Parent |
| POST | `/parent/approvals/{task}/reject` | Parent |
| GET | `/child/dashboard` | Child |
| POST | `/child/tasks/{task}/submit` | Child |

## Deploy

```bash
composer install --no-dev
php artisan migrate --force --seed
php artisan config:cache
php artisan route:cache
```

Point web server to `backend/public`.
