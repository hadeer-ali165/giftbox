import 'package:gift_box/services/api_client.dart';

class GiftBoxApi {
  GiftBoxApi({ApiClient? client}) : _client = client ?? ApiClient();

  final ApiClient _client;

  ApiClient get client => _client;

  Future<Map<String, dynamic>> loginParent({
    required String email,
    required String password,
  }) {
    return _client.post('/auth/parent/login', body: {
      'email': email.trim().toLowerCase(),
      'password': password,
    });
  }

  Future<Map<String, dynamic>> loginChild({
    required String username,
    required String pin,
  }) {
    return _client.post('/auth/child/login', body: {
      'username': username.trim().toLowerCase(),
      'pin': pin,
    });
  }

  Future<void> logout() => _client.post('/auth/logout');

  Future<Map<String, dynamic>> me() => _client.get('/auth/me');

  Future<Map<String, dynamic>> updateParentAccount({
    String? email,
    String? password,
    required String currentPassword,
  }) {
    return _client.patch('/parent/account', body: {
      if (email != null) 'email': email.trim().toLowerCase(),
      if (password != null && password.isNotEmpty) 'password': password,
      'current_password': currentPassword,
    });
  }

  Future<List<Map<String, dynamic>>> getChildren() async {
    final data = await _client.get('/parent/children');
    return List<Map<String, dynamic>>.from(data['children'] as List);
  }

  Future<Map<String, dynamic>> createChild({
    required String name,
    required String username,
    required String pin,
    String? avatarUrl,
  }) {
    return _client.post('/parent/children', body: {
      'name': name,
      'username': username,
      'pin': pin,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
    });
  }

  Future<Map<String, dynamic>> updateChild(
    int childId, {
    String? name,
    String? username,
    String? pin,
    String? avatarUrl,
    bool clearAvatar = false,
  }) {
    return _client.patch('/parent/children/$childId', body: {
      if (name != null) 'name': name,
      if (username != null) 'username': username,
      if (pin != null && pin.isNotEmpty) 'pin': pin,
      if (clearAvatar) 'avatar_url': null,
      if (!clearAvatar && avatarUrl != null) 'avatar_url': avatarUrl,
    });
  }

  Future<void> deleteChild(int childId) =>
      _client.delete('/parent/children/$childId');

  Future<List<Map<String, dynamic>>> getParentTasks({int? childId}) async {
    final path = childId == null
        ? '/parent/tasks'
        : '/parent/tasks?child_id=$childId';
    final data = await _client.get(path);
    return List<Map<String, dynamic>>.from(data['tasks'] as List);
  }

  Future<Map<String, dynamic>> createTask({
    required String title,
    required int points,
    required String type,
    String? description,
    int? childId,
    String? iconKey,
  }) {
    return _client.post('/parent/tasks', body: {
      'title': title,
      'points': points,
      'type': type,
      if (description != null) 'description': description,
      if (childId != null) 'child_id': childId,
      if (iconKey != null) 'icon_key': iconKey,
    });
  }

  Future<Map<String, dynamic>> deleteTask(int taskId) =>
      _client.delete('/parent/tasks/$taskId');

  Future<List<Map<String, dynamic>>> getApprovals() async {
    final data = await _client.get('/parent/approvals');
    return List<Map<String, dynamic>>.from(data['approvals'] as List);
  }

  Future<Map<String, dynamic>> approveTask(int taskId) =>
      _client.post('/parent/approvals/$taskId/approve');

  Future<void> rejectTask(int taskId) =>
      _client.post('/parent/approvals/$taskId/reject');

  Future<Map<String, dynamic>> updateLampSettings(
    int childId, {
    int? lampTargetPoints,
    bool? isLampOn,
  }) {
    return _client.patch('/parent/children/$childId/lamp', body: {
      if (lampTargetPoints != null) 'lamp_target_points': lampTargetPoints,
      if (isLampOn != null) 'is_lamp_on': isLampOn,
    });
  }

  Future<Map<String, dynamic>> toggleLamp(int childId) =>
      _client.post('/parent/children/$childId/lamp/toggle');

  Future<Map<String, dynamic>> getChildDashboard() =>
      _client.get('/child/dashboard');

  Future<Map<String, dynamic>> submitTask(int taskId, String childDetails) {
    return _client.post('/child/tasks/$taskId/submit', body: {
      'child_details': childDetails,
    });
  }

  Future<Map<String, dynamic>> turnOffLamp({bool resetCycle = false}) =>
      _client.post('/child/lamp/off', body: {
        if (resetCycle) 'reset_cycle': true,
      });

  Future<Map<String, dynamic>> getNotifications() =>
      _client.get('/parent/notifications');

  Future<void> markNotificationRead(int notificationId) =>
      _client.patch('/parent/notifications/$notificationId/read');

  Future<List<Map<String, dynamic>>> getTaskGroups({int? childId}) async {
    final path = childId == null
        ? '/parent/task-groups'
        : '/parent/task-groups?child_id=$childId';
    final data = await _client.get(path);
    return List<Map<String, dynamic>>.from(data['task_groups'] as List);
  }

  Future<Map<String, dynamic>> createTaskGroup({
    required int childId,
    required String title,
    String? description,
    required List<Map<String, dynamic>> tasks,
    required List<Map<String, dynamic>> questions,
    required List<Map<String, dynamic>> giftSlots,
  }) {
    return _client.post('/parent/task-groups', body: {
      'child_id': childId,
      'title': title,
      if (description != null) 'description': description,
      'tasks': tasks,
      'questions': questions,
      'gift_slots': giftSlots,
    });
  }

  Future<List<Map<String, dynamic>>> getParentGiftStore({int? childId}) async {
    final path = childId == null
        ? '/parent/gift-store'
        : '/parent/gift-store?child_id=$childId';
    final data = await _client.get(path);
    return List<Map<String, dynamic>>.from(data['prizes'] as List);
  }

  Future<void> deleteGiftPrize(int prizeId) =>
      _client.delete('/parent/gift-store/$prizeId');

  Future<Map<String, dynamic>> getActiveTaskGroup() =>
      _client.get('/child/task-groups/active');

  Future<Map<String, dynamic>> getTaskGroup(int groupId) =>
      _client.get('/child/task-groups/$groupId');

  Future<Map<String, dynamic>> submitTaskGroupQuiz(
    int groupId, {
    required List<Map<String, dynamic>> answers,
  }) {
    return _client.post('/child/task-groups/$groupId/quiz', body: {
      'answers': answers,
    });
  }

  Future<Map<String, dynamic>> pickTaskGroupGift(
    int groupId, {
    required int slotNumber,
  }) {
    return _client.post('/child/task-groups/$groupId/pick-gift', body: {
      'slot_number': slotNumber,
    });
  }

  Future<List<Map<String, dynamic>>> getChildGiftPrizes() async {
    final data = await _client.get('/child/gift-store');
    return List<Map<String, dynamic>>.from(data['prizes'] as List);
  }

  Future<void> registerDeviceToken({
    required String token,
    required String platform,
  }) {
    return _client.post('/device-tokens', body: {
      'token': token,
      'platform': platform,
    }).then((_) {});
  }

  Future<void> revokeDeviceToken({required String token}) {
    return _client.post('/device-tokens/revoke', body: {
      'token': token,
    }).then((_) {});
  }
}
