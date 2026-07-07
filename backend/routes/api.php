<?php

use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\DeviceTokenController;
use App\Http\Controllers\Api\Child\DashboardController as ChildDashboardController;
use App\Http\Controllers\Api\Child\LampController as ChildLampController;
use App\Http\Controllers\Api\Child\TaskGroupController as ChildTaskGroupController;
use App\Http\Controllers\Api\Child\TaskController as ChildTaskController;
use App\Http\Controllers\Api\Parent\AccountController;
use App\Http\Controllers\Api\Parent\ApprovalController;
use App\Http\Controllers\Api\Parent\ChildController;
use App\Http\Controllers\Api\Parent\LampController as ParentLampController;
use App\Http\Controllers\Api\Parent\NotificationController;
use App\Http\Controllers\Api\Parent\TaskGroupController as ParentTaskGroupController;
use App\Http\Controllers\Api\Parent\TaskController as ParentTaskController;
use Illuminate\Support\Facades\Route;

Route::prefix('v1')->group(function () {
    Route::post('/auth/parent/login', [AuthController::class, 'loginParent']);
    Route::post('/auth/child/login', [AuthController::class, 'loginChild']);

    Route::middleware('auth:sanctum')->group(function () {
        Route::post('/auth/logout', [AuthController::class, 'logout']);
        Route::get('/auth/me', [AuthController::class, 'me']);

        Route::post('/device-tokens', [DeviceTokenController::class, 'store']);
        Route::post('/device-tokens/revoke', [DeviceTokenController::class, 'revoke']);

        Route::middleware('parent.auth')->prefix('parent')->group(function () {
            Route::patch('/account', [AccountController::class, 'update']);
            Route::get('/children', [ChildController::class, 'index']);
            Route::post('/children', [ChildController::class, 'store']);
            Route::patch('/children/{childId}', [ChildController::class, 'update'])->whereNumber('childId');
            Route::delete('/children/{childId}', [ChildController::class, 'destroy'])->whereNumber('childId');
            Route::get('/children/{childId}/dashboard', [ChildController::class, 'dashboard'])->whereNumber('childId');

            Route::get('/tasks', [ParentTaskController::class, 'index']);
            Route::post('/tasks', [ParentTaskController::class, 'store']);
            Route::delete('/tasks/{task}', [ParentTaskController::class, 'destroy']);

            Route::get('/task-groups', [ParentTaskGroupController::class, 'index']);
            Route::post('/task-groups', [ParentTaskGroupController::class, 'store']);
            Route::get('/gift-store', [ParentTaskGroupController::class, 'giftStore']);
            Route::delete('/gift-store/{prize}', [ParentTaskGroupController::class, 'destroyGiftPrize']);

            Route::get('/approvals', [ApprovalController::class, 'index']);
            Route::post('/approvals/{task}/approve', [ApprovalController::class, 'approve']);
            Route::post('/approvals/{task}/reject', [ApprovalController::class, 'reject']);

            Route::get('/notifications', [NotificationController::class, 'index']);
            Route::patch('/notifications/{notificationId}/read', [NotificationController::class, 'markRead'])->whereNumber('notificationId');

            Route::patch('/children/{childId}/lamp', [ParentLampController::class, 'updateSettings'])->whereNumber('childId');
            Route::post('/children/{childId}/lamp/toggle', [ParentLampController::class, 'toggle'])->whereNumber('childId');
        });

        Route::middleware('child.auth')->prefix('child')->group(function () {
            Route::get('/dashboard', [ChildDashboardController::class, 'show']);
            Route::get('/tasks', [ChildTaskController::class, 'index']);
            Route::post('/tasks/{taskId}/submit', [ChildTaskController::class, 'submit'])->whereNumber('taskId');
            Route::get('/task-groups/active', [ChildTaskGroupController::class, 'active']);
            Route::get('/task-groups/{groupId}', [ChildTaskGroupController::class, 'show'])->whereNumber('groupId');
            Route::post('/task-groups/{groupId}/quiz', [ChildTaskGroupController::class, 'submitQuiz'])->whereNumber('groupId');
            Route::post('/task-groups/{groupId}/pick-gift', [ChildTaskGroupController::class, 'pickGift'])->whereNumber('groupId');
            Route::get('/gift-store', [ChildTaskGroupController::class, 'myPrizes']);
            Route::post('/lamp/off', [ChildLampController::class, 'turnOff']);
        });
    });
});
