import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gift_box/models/app_notification.dart';
import 'package:gift_box/models/approval_request.dart';
import 'package:gift_box/models/child_account.dart';
import 'package:gift_box/models/child_gift_prize.dart';
import 'package:gift_box/models/task.dart';
import 'package:gift_box/models/task_group.dart';
import 'package:gift_box/services/api_exception.dart';
import 'package:gift_box/services/api_mappers.dart';
import 'package:gift_box/services/giftbox_api.dart';
import 'package:gift_box/services/push_notification_service.dart';
import 'package:gift_box/services/task_icon_mapper.dart';

class AppController extends ChangeNotifier {
  AppController({GiftBoxApi? api}) : _api = api ?? GiftBoxApi();

  final GiftBoxApi _api;

  GiftBoxApi get api => _api;

  static const int defaultLampTargetPoints = 100;

  List<ChildAccount> _children = [];
  List<Task> _tasks = [];
  List<ApprovalRequest> _pendingApprovals = [];
  List<AppNotification> _notifications = [];
  List<TaskGroup> _taskGroups = [];
  TaskGroup? _activeTaskGroup;
  List<ChildGiftPrize> _giftPrizes = [];
  int _currentPoints = 0;
  int _lampTargetPoints = defaultLampTargetPoints;
  int _readyRewards = 0;
  ChildAccount? _loggedInChild;
  int? _activeChildId;
  bool _isParentLoggedIn = false;
  String _parentEmail = '';
  bool _isLampOn = false;
  Locale _locale = const Locale('ar');
  bool _isLoading = false;
  bool _isRestoringSession = true;

  Locale get locale => _locale;
  bool get isLoading => _isLoading;
  List<ChildAccount> get children => List.unmodifiable(_children);
  List<Task> get tasks => List.unmodifiable(_tasks);
  List<ApprovalRequest> get pendingApprovals =>
      List.unmodifiable(_pendingApprovals);
  List<AppNotification> get notifications => List.unmodifiable(_notifications);
  List<TaskGroup> get taskGroups => List.unmodifiable(_taskGroups);
  TaskGroup? get activeTaskGroup => _activeTaskGroup;
  List<ChildGiftPrize> get giftPrizes => List.unmodifiable(_giftPrizes);
  bool get hasQuizAvailable => _activeTaskGroup?.isQuizAvailable ?? false;
  bool get hasGiftPickAvailable => _activeTaskGroup?.isGiftPickAvailable ?? false;
  bool get hasGroupedTasks =>
      _tasks.any((t) => t.taskGroupId != null && t.taskGroupId!.isNotEmpty);
  int get unreadNotificationCount =>
      _notifications.where((n) => !n.isRead).length;
  int get currentPoints => _currentPoints;
  int get lampTargetPoints => _lampTargetPoints;
  int get readyRewards => _readyRewards;
  ChildAccount? get loggedInChild => _loggedInChild;
  ChildAccount? get activeChild =>
      _loggedInChild ??
      (_children.isNotEmpty
          ? _children.firstWhere(
              (c) => c.id == _activeChildId,
              orElse: () => _children.first,
            )
          : null);
  bool get isParentLoggedIn => _isParentLoggedIn;
  String get parentEmail => _parentEmail;
  bool get isRestoringSession => _isRestoringSession;
  bool get isLampOn => _isLampOn;
  String get activeChildName => activeChild?.name ?? '';
  String? get activeChildAvatarPath => activeChild?.displayAvatar;

  double get lampProgress =>
      (_currentPoints / _lampTargetPoints).clamp(0.0, 1.0);

  int get completedTasksCount =>
      _tasks.where((t) => t.status == TaskStatus.completed).length;

  bool get isLampTargetReached =>
      _currentPoints >= _lampTargetPoints && !_isLampOn;

  void setLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
  }

  void bindPushNotifications() {
    PushNotificationService.instance.bindTokenHandler(_registerDevicePushToken);
  }

  Future<void> _registerDevicePushToken(String token) async {
    if (!_isParentLoggedIn && _loggedInChild == null) return;

    try {
      await api.registerDeviceToken(
        token: token,
        platform: Platform.isAndroid ? 'android' : 'ios',
      );
    } catch (_) {}
  }

  Future<void> _syncPushToken() async {
    await PushNotificationService.instance.syncToken();
  }

  Future<String?> loginParent(String email, String password) async {
    try {
      _setLoading(true);
      final data = await api.loginParent(email: email, password: password);
      await api.client.saveToken(data['token'] as String);
      await api.client.saveRole('parent');
      _isParentLoggedIn = true;
      _loggedInChild = null;
      _applyParentUserJson(data['user'] as Map<String, dynamic>?);
      await _refreshParentData();
      await refreshNotifications();
      await refreshGiftStore();
      await _syncPushToken();
      return null;
    } on ApiException catch (e) {
      return e.message;
    } finally {
      _setLoading(false);
    }
  }

  Future<String?> loginChild(String username, String pin) async {
    try {
      _setLoading(true);
      final data = await api.loginChild(username: username, pin: pin);
      await api.client.saveToken(data['token'] as String);
      await api.client.saveRole('child');
      _isParentLoggedIn = false;
      await _refreshChildData(
        childFromJson(data['child'] as Map<String, dynamic>),
      );
      await _syncPushToken();
      return null;
    } on ApiException catch (e) {
      return e.message;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> restoreSession() async {
    try {
      await _restoreSessionInner().timeout(const Duration(seconds: 20));
    } on ApiException catch (e) {
      if (e.statusCode == 401) {
        await api.client.clearToken();
      }
      _isParentLoggedIn = false;
      _loggedInChild = null;
    } catch (_) {
      _isParentLoggedIn = false;
      _loggedInChild = null;
    } finally {
      _isRestoringSession = false;
      notifyListeners();
    }
  }

  Future<void> _restoreSessionInner() async {
    await api.client.loadToken();
    final token = api.client.token;
    if (token == null || token.isEmpty) return;

    final data = await api.me();
    final role = data['role'] as String?;

    if (role == 'parent') {
      _isParentLoggedIn = true;
      _loggedInChild = null;
      _applyParentUserJson(data['user'] as Map<String, dynamic>?);
      await api.client.saveRole('parent');
      await _refreshParentData();
      await refreshNotifications();
      await refreshGiftStore();
      await _syncPushToken();
      return;
    }

    if (role == 'child' && data['child'] is Map<String, dynamic>) {
      _isParentLoggedIn = false;
      await api.client.saveRole('child');
      await _refreshChildData(
        childFromJson(data['child'] as Map<String, dynamic>),
      );
      await _syncPushToken();
    }
  }

  Future<void> logout() async {
    final pushToken = PushNotificationService.instance.lastToken;
    if (pushToken != null) {
      try {
        await api.revokeDeviceToken(token: pushToken);
      } catch (_) {}
    }
    try {
      await api.logout();
    } catch (_) {}
    await PushNotificationService.instance.clearToken();
    await api.client.clearToken();
    _isParentLoggedIn = false;
    _loggedInChild = null;
    _parentEmail = '';
    _children = [];
    _tasks = [];
    _pendingApprovals = [];
    _notifications = [];
    _taskGroups = [];
    _activeTaskGroup = null;
    _giftPrizes = [];
    _currentPoints = 0;
    _lampTargetPoints = defaultLampTargetPoints;
    _readyRewards = 0;
    _isLampOn = false;
    _activeChildId = null;
    notifyListeners();
  }

  Future<String?> toggleLamp() async {
    final childId = _activeChildId;
    if (childId == null) return 'no_child';

    try {
      final data = await api.toggleLamp(childId);
      _applyChildJson(data['child'] as Map<String, dynamic>);
      _readyRewards = isLampTargetReached ? 1 : 0;
      notifyListeners();
      return null;
    } on ApiException catch (e) {
      return e.message.isNotEmpty ? e.message : 'lamp_failed';
    }
  }

  void setLampOn(bool value) {
    if (_isLampOn == value) return;
    _isLampOn = value;
    _readyRewards = isLampTargetReached ? 1 : 0;
    notifyListeners();
  }

  Future<void> turnOffLampIfOn({bool resetCycle = false}) async {
    if (!_isLampOn && !resetCycle) return;

    try {
      final data = await api.turnOffLamp(resetCycle: resetCycle);
      if (data['child'] is Map<String, dynamic>) {
        _applyChildJson(data['child'] as Map<String, dynamic>);
      } else if (resetCycle) {
        _currentPoints = 0;
        _isLampOn = false;
      } else {
        _isLampOn = false;
      }
      _readyRewards = isLampTargetReached ? 1 : 0;
      notifyListeners();
    } catch (_) {
      if (resetCycle) {
        _currentPoints = 0;
        _isLampOn = false;
        _readyRewards = 0;
        notifyListeners();
      }
    }
  }

  Future<String?> setLampTargetPoints(int points) async {
    final clamped = points.clamp(10, 500);
    if (_lampTargetPoints == clamped) return null;

    final childId = _activeChildId;
    if (childId == null) return 'no_child';
    try {
      final data = await api.updateLampSettings(
        childId,
        lampTargetPoints: clamped,
      );
      _applyChildJson(data['child'] as Map<String, dynamic>);
      _readyRewards = isLampTargetReached ? 1 : 0;
    } on ApiException catch (e) {
      return e.message.isNotEmpty ? e.message : 'lamp_failed';
    }
    notifyListeners();
    return null;
  }

  Future<String?> selectActiveChild(int childId) async {
    if (_activeChildId == childId && _tasks.isNotEmpty) return null;

    _activeChildId = childId;

    if (!_isParentLoggedIn) {
      notifyListeners();
      return null;
    }

    try {
      final childrenJson = await api.getChildren();
      _children = childrenJson.map(childFromJson).toList();
      final activeJson = childrenJson.firstWhere((c) => c['id'] == childId);
      _applyChildJson(activeJson);

      final tasksJson = await api.getParentTasks(childId: childId);
      _tasks = tasksJson.map(taskFromJson).toList();

      final approvalsJson = await api.getApprovals();
      _pendingApprovals = approvalsJson.map(approvalFromJson).toList();
      _readyRewards = isLampTargetReached ? 1 : 0;

      await refreshGiftStore();
      await _refreshTaskGroups();

      notifyListeners();
      return null;
    } on ApiException catch (e) {
      return e.message.isNotEmpty ? e.message : 'load_failed';
    }
  }

  Future<String?> createChildAccount({
    required String name,
    required String username,
    required String pin,
    String? avatarPath,
  }) async {
    try {
      final data = await api.createChild(
        name: name,
        username: username,
        pin: pin,
      );
      final child = childFromJson(data['child'] as Map<String, dynamic>);
      _children.add(child);
      if (_activeChildId == null) {
        _activeChildId = child.id;
        _applyChildJson(data['child'] as Map<String, dynamic>);
      }
      notifyListeners();
      return null;
    } on ApiException catch (e) {
      return e.message;
    }
  }

  Future<String?> updateParentAccount({
    required String email,
    String? password,
    required String currentPassword,
  }) async {
    final trimmedEmail = email.trim().toLowerCase();
    final emailChanged = trimmedEmail != _parentEmail;
    final passwordChanged = password != null && password.isNotEmpty;

    if (!emailChanged && !passwordChanged) return null;

    try {
      final data = await api.updateParentAccount(
        email: emailChanged ? trimmedEmail : null,
        password: passwordChanged ? password : null,
        currentPassword: currentPassword,
      );
      _applyParentUserJson(data['user'] as Map<String, dynamic>?);
      notifyListeners();
      return null;
    } on ApiException catch (e) {
      final msg = e.message;
      if (msg.contains('Current password is incorrect')) {
        return 'wrong_current_password';
      }
      if (msg.contains('already in use')) {
        return 'email_taken';
      }
      if (e.statusCode == 401) return 'unauthenticated';
      return msg.isNotEmpty ? msg : 'update_failed';
    }
  }

  Future<String?> updateChildAccount({
    required int childId,
    required String name,
    required String username,
    String? pin,
    String? avatarPath,
    bool removeAvatar = false,
  }) async {
    try {
      await api.updateChild(
        childId,
        name: name,
        username: username,
        pin: pin,
        clearAvatar: removeAvatar,
      );
      await _reloadChildrenFromApi();
      final index = _children.indexWhere((c) => c.id == childId);
      if (index >= 0) {
        _children[index] = _children[index].copyWith(
          avatarPath:
              removeAvatar ? null : (avatarPath ?? _children[index].avatarPath),
          pin: pin?.isNotEmpty == true ? pin : _children[index].pin,
          clearAvatar: removeAvatar && avatarPath == null,
        );
      }
      notifyListeners();
      return null;
    } on ApiException catch (e) {
      final msg = e.message.isNotEmpty ? e.message : 'update_failed';
      if (e.statusCode == 401) return 'unauthenticated';
      return msg;
    }
  }

  Future<void> _reloadChildrenFromApi() async {
    final childrenJson = await api.getChildren();
    _children = childrenJson.map(childFromJson).toList();
  }

  Future<String?> deleteChildAccount(int childId) async {
    try {
      await api.deleteChild(childId);

      if (_activeChildId == childId) {
        _activeChildId = null;
      }

      await _refreshParentData();
      notifyListeners();
      return null;
    } on ApiException catch (e) {
      return e.message;
    }
  }

  Future<String?> submitTaskForApproval(
    String taskId, {
    required String childDetails,
  }) async {
    final details = childDetails.trim();
    if (details.isEmpty) return 'empty_details';

    try {
      final data = await api.submitTask(int.parse(taskId), details);
      final updated = taskFromJson(data['task'] as Map<String, dynamic>);
      final index = _tasks.indexWhere((t) => t.id == taskId);
      if (index >= 0) {
        _tasks[index] = updated;
      }
      notifyListeners();
      return null;
    } on ApiException catch (e) {
      return e.message.isNotEmpty ? e.message : 'submit_failed';
    }
  }

  Future<bool> approveRequest(String approvalId) async {
    final data = await api.approveTask(int.parse(approvalId));
    final targetReached = data['target_reached'] as bool? ?? false;

    if (data['child'] is Map<String, dynamic>) {
      _applyChildJson(data['child'] as Map<String, dynamic>);
    }

    _pendingApprovals = _pendingApprovals
        .where((a) => a.id != approvalId && a.taskId != approvalId)
        .toList();
    notifyListeners();

    await refreshApprovals();

    try {
      await _refreshParentData();
      await refreshNotifications();
    } catch (_) {}

    notifyListeners();
    return targetReached;
  }

  Future<void> refreshApprovals() async {
    if (!_isParentLoggedIn) return;

    try {
      final approvalsJson = await api.getApprovals();
      _pendingApprovals = approvalsJson.map(approvalFromJson).toList();
      notifyListeners();
    } catch (_) {}
  }

  Future<void> rejectRequest(String approvalId) async {
    await api.rejectTask(int.parse(approvalId));
    await _refreshParentData();
    notifyListeners();
  }

  Future<void> addTask({
    required String title,
    required int points,
    required TaskCategory category,
    required String description,
    String? iconKey,
  }) async {
    final resolvedIconKey = iconKey ??
        defaultTaskIconKey(
          needsFocus: category == TaskCategory.needsFocus,
        );

    await api.createTask(
      title: title,
      points: points,
      type: taskTypeToApi(category),
      description: description,
      childId: _activeChildId,
      iconKey: resolvedIconKey,
    );
    await _refreshParentData();
    notifyListeners();
  }

  Future<String?> deleteTask(String taskId) async {
    try {
      final data = await api.deleteTask(int.parse(taskId));
      if (data['child'] is Map<String, dynamic>) {
        _applyChildJson(data['child'] as Map<String, dynamic>);
      }
      _tasks.removeWhere((t) => t.id == taskId);
      _pendingApprovals.removeWhere((a) => a.taskId == taskId);
      notifyListeners();
      return null;
    } on ApiException catch (e) {
      return e.message.isNotEmpty ? e.message : 'delete_failed';
    }
  }

  Future<void> refreshNotifications() async {
    if (!_isParentLoggedIn) return;

    try {
      final data = await api.getNotifications();
      final items = List<Map<String, dynamic>>.from(
        data['notifications'] as List,
      );
      _notifications = items.map(notificationFromJson).toList();
      if (_activeChildId != null) {
        await _refreshParentData();
      }
      notifyListeners();
    } catch (_) {}
  }

  Future<void> markNotificationRead(String notificationId) async {
    await api.markNotificationRead(int.parse(notificationId));
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index >= 0) {
      _notifications[index] = _notifications[index].copyWith(
        readAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  Future<void> refreshChildSession() async {
    final child = _loggedInChild;
    if (child == null || _isParentLoggedIn) return;

    try {
      await _refreshChildData(child);
      notifyListeners();
    } catch (_) {}
  }

  Future<void> _refreshParentData() async {
    final childrenJson = await api.getChildren();
    _children = childrenJson.map(childFromJson).toList();

    if (_children.isEmpty) {
      _tasks = [];
      _pendingApprovals = [];
      _readyRewards = 0;
      return;
    }

    _activeChildId ??= _children.first.id;
    if (_children.every((c) => c.id != _activeChildId)) {
      _activeChildId = _children.first.id;
    }
    final activeJson = childrenJson.firstWhere(
      (c) => c['id'] == _activeChildId,
      orElse: () => childrenJson.first,
    );
    _applyChildJson(activeJson);

    final activeId = activeJson['id'] as int;
    final tasksJson = await api.getParentTasks(childId: activeId);
    _tasks = tasksJson.map(taskFromJson).toList();

    final approvalsJson = await api.getApprovals();
    _pendingApprovals = approvalsJson.map(approvalFromJson).toList();
    _readyRewards = isLampTargetReached ? 1 : 0;

    await refreshGiftStore();
    await _refreshTaskGroups();
  }

  Future<void> _refreshChildData(ChildAccount child) async {
    _loggedInChild = child;
    final data = await api.getChildDashboard();
    _applyChildJson(data['child'] as Map<String, dynamic>);
    _loggedInChild = childFromJson(data['child'] as Map<String, dynamic>);
    _readyRewards = data['ready_rewards'] as int? ?? (isLampTargetReached ? 1 : 0);
    final tasksJson = List<Map<String, dynamic>>.from(data['tasks'] as List);
    _tasks = tasksJson.map(taskFromJson).toList();
    _activeTaskGroup = taskGroupFromJson(
      data['task_group'] as Map<String, dynamic>?,
    );
    _applyTaskGroupRewards();
    await refreshGiftStore();
  }

  Future<void> refreshActiveTaskGroup() async {
    if (_isParentLoggedIn || _loggedInChild == null) return;

    try {
      final data = await api.getActiveTaskGroup();
      _activeTaskGroup = taskGroupFromJson(
        data['task_group'] as Map<String, dynamic>?,
      );
      _applyTaskGroupRewards();
      notifyListeners();
    } catch (_) {
      try {
        final dashboard = await api.getChildDashboard();
        _activeTaskGroup = taskGroupFromJson(
          dashboard['task_group'] as Map<String, dynamic>?,
        );
        _applyTaskGroupRewards();
        notifyListeners();
      } catch (_) {}
    }
  }

  Future<void> refreshTaskGroupById(String groupId) async {
    if (_isParentLoggedIn || _loggedInChild == null) return;

    try {
      final data = await api.getTaskGroup(int.parse(groupId));
      _activeTaskGroup = taskGroupFromJson(
        data['task_group'] as Map<String, dynamic>?,
      );
      _applyTaskGroupRewards();
      notifyListeners();
    } catch (_) {}
  }

  void _applyTaskGroupRewards() {
    if (_activeTaskGroup?.isGiftPickAvailable == true ||
        _activeTaskGroup?.isQuizAvailable == true) {
      _readyRewards = 1;
    }
  }

  Future<void> _refreshTaskGroups() async {
    if (!_isParentLoggedIn || _activeChildId == null) return;

    try {
      final groupsJson = await api.getTaskGroups(childId: _activeChildId);
      _taskGroups = groupsJson
          .map((g) => taskGroupFromJson(g)!)
          .toList();
    } catch (_) {
      _taskGroups = [];
    }
  }

  Future<void> refreshGiftStore() async {
    try {
      if (_isParentLoggedIn) {
        final prizesJson = await api.getParentGiftStore(childId: _activeChildId);
        _giftPrizes = prizesJson.map(childGiftPrizeFromJson).toList();
      } else if (_loggedInChild != null) {
        final prizesJson = await api.getChildGiftPrizes();
        _giftPrizes = prizesJson.map(childGiftPrizeFromJson).toList();
      }
      notifyListeners();
    } catch (_) {}
  }

  Future<String?> deleteGiftPrize(String prizeId) async {
    if (!_isParentLoggedIn) return 'forbidden';

    try {
      await api.deleteGiftPrize(int.parse(prizeId));
      _giftPrizes.removeWhere((p) => p.id == prizeId);
      notifyListeners();
      return null;
    } on ApiException catch (e) {
      return e.message.isNotEmpty ? e.message : 'delete_failed';
    }
  }

  Future<String?> createTaskGroup({
    required String title,
    String? description,
    required List<Map<String, dynamic>> tasks,
    required List<Map<String, dynamic>> questions,
    required List<Map<String, dynamic>> giftSlots,
  }) async {
    final childId = _activeChildId;
    if (childId == null) return 'no_child';

    try {
      await api.createTaskGroup(
        childId: childId,
        title: title,
        description: description,
        tasks: tasks,
        questions: questions,
        giftSlots: giftSlots,
      );
      await _refreshParentData();
      notifyListeners();
      return null;
    } on ApiException catch (e) {
      return e.message.isNotEmpty ? e.message : 'create_failed';
    }
  }

  Future<String?> submitTaskGroupQuiz(
    Map<String, String> answersByQuestionId, {
    String? groupId,
  }) async {
    if (_activeTaskGroup?.isGiftPickAvailable == true) return null;

    final resolvedGroupId = groupId ?? _activeTaskGroup?.id;
    if (resolvedGroupId == null) {
      await refreshActiveTaskGroup();
      if (_activeTaskGroup?.isGiftPickAvailable == true) return null;
      return 'quiz_unavailable';
    }

    try {
      final answers = answersByQuestionId.entries
          .map((e) => {
                'question_id': int.parse(e.key),
                'option_id': int.parse(e.value),
              })
          .toList();

      final data = await api.submitTaskGroupQuiz(
        int.parse(resolvedGroupId),
        answers: answers,
      );

      _activeTaskGroup = taskGroupFromJson(
        data['task_group'] as Map<String, dynamic>?,
      );
      if (_activeTaskGroup == null) {
        await refreshActiveTaskGroup();
      }
      if (_activeTaskGroup?.isGiftPickAvailable == true) {
        _readyRewards = 1;
      }
      notifyListeners();
      return null;
    } on ApiException catch (e) {
      await refreshTaskGroupById(resolvedGroupId);
      if (_activeTaskGroup?.isGiftPickAvailable == true) {
        notifyListeners();
        return null;
      }
      await refreshActiveTaskGroup();
      if (_activeTaskGroup?.isGiftPickAvailable == true) {
        notifyListeners();
        return null;
      }
      return e.message.isNotEmpty ? e.message : 'quiz_failed';
    }
  }

  Future<ChildGiftPrize?> pickTaskGroupGift(int slotNumber) async {
    final group = _activeTaskGroup;
    if (group == null || !group.isGiftPickAvailable) return null;

    final groupId = group.id;

    try {
      final data = await api.pickTaskGroupGift(
        int.parse(groupId),
        slotNumber: slotNumber,
      );

      return _applyPickGiftResponse(data, groupId: groupId);
    } on ApiException {
      await refreshGiftStore();
      await refreshActiveTaskGroup();

      final existing = _giftPrizes
          .where((p) => p.taskGroupId == groupId)
          .firstOrNull;
      if (existing != null) {
        _activeTaskGroup = null;
        _readyRewards = isLampTargetReached ? 1 : 0;
        notifyListeners();
        return existing;
      }
      return null;
    }
  }

  ChildGiftPrize? _applyPickGiftResponse(
    Map<String, dynamic> data, {
    required String groupId,
  }) {
    final prizeJson = data['prize'] as Map<String, dynamic>?;
    if (prizeJson == null) return null;

    final prize = childGiftPrizeFromJson(prizeJson);
    if (data['child'] is Map<String, dynamic>) {
      _applyChildJson(data['child'] as Map<String, dynamic>);
    }
    _activeTaskGroup = null;
    _giftPrizes = [
      prize,
      ..._giftPrizes.where((p) => p.id != prize.id),
    ];
    _readyRewards = isLampTargetReached ? 1 : 0;
    notifyListeners();
    return prize;
  }

  void _applyParentUserJson(Map<String, dynamic>? user) {
    if (user == null) return;
    final email = user['email'] as String?;
    if (email != null && email.isNotEmpty) {
      _parentEmail = email;
    }
  }

  void _applyChildJson(Map<String, dynamic> child) {
    applyChildState(
      child: child,
      setPoints: (v) => _currentPoints = v,
      setLampTarget: (v) => _lampTargetPoints = v,
      setLampOn: (v) => _isLampOn = v,
    );
    final id = child['id'] as int?;
    if (id != null) {
      _activeChildId = id;
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
