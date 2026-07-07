import 'package:gift_box/models/app_notification.dart';
import 'package:gift_box/models/child_gift_prize.dart';
import 'package:gift_box/models/gift_slot.dart';
import 'package:gift_box/models/quiz_question.dart';
import 'package:gift_box/models/task_group.dart';
import 'package:gift_box/models/approval_request.dart';
import 'package:gift_box/models/child_account.dart';
import 'package:gift_box/models/task.dart';
import 'package:gift_box/services/task_icon_mapper.dart';

int _readInt(dynamic value, {int fallback = 0}) {
  if (value is int) return value;
  if (value is String) return int.tryParse(value) ?? fallback;
  if (value is num) return value.toInt();
  return fallback;
}

ChildAccount childFromJson(Map<String, dynamic> json) {
  return ChildAccount(
    id: json['id'] as int,
    name: json['name'] as String,
    username: (json['username'] as String?) ?? '',
    avatarUrl: json['avatar_url'] as String?,
  );
}

Task taskFromJson(Map<String, dynamic> json) {
  final type = json['type'] as String? ?? 'positive';
  final status = json['status'] as String? ?? 'available';

  return Task(
    id: json['id'].toString(),
    title: json['title'] as String,
    points: json['points'] as int,
    description: (json['description'] as String?) ?? '',
    icon: taskIconFromKey(json['icon_key'] as String?),
    category: type == 'needs_work'
        ? TaskCategory.needsFocus
        : TaskCategory.positive,
    status: _statusFromApi(status),
    taskGroupId: json['task_group_id']?.toString(),
  );
}

TaskStatus _statusFromApi(String status) {
  switch (status) {
    case 'pending':
      return TaskStatus.pendingApproval;
    case 'completed':
      return TaskStatus.completed;
    default:
      return TaskStatus.active;
  }
}

String taskTypeToApi(TaskCategory category) {
  return category == TaskCategory.needsFocus ? 'needs_work' : 'positive';
}

ApprovalRequest approvalFromJson(Map<String, dynamic> json) {
  return ApprovalRequest(
    id: json['id'].toString(),
    taskId: json['task_id'].toString(),
    taskTitle: json['task_title'] as String,
    points: json['points'] as int,
    childDetails: (json['child_details'] as String?) ?? '',
  );
}

AppNotification notificationFromJson(Map<String, dynamic> json) {
  return AppNotification(
    id: json['id'].toString(),
    type: json['type'] as String? ?? '',
    title: json['title'] as String? ?? '',
    body: json['body'] as String? ?? '',
    childId: json['child_id']?.toString(),
    childName: json['child_name'] as String?,
    readAt: json['read_at'] != null
        ? DateTime.tryParse(json['read_at'] as String)
        : null,
    createdAt: json['created_at'] != null
        ? DateTime.tryParse(json['created_at'] as String)
        : null,
  );
}

void applyChildState({
  required void Function(int points) setPoints,
  required void Function(int target) setLampTarget,
  required void Function(bool on) setLampOn,
  required Map<String, dynamic> child,
}) {
  setPoints(child['total_points'] as int? ?? 0);
  setLampTarget(child['lamp_target_points'] as int? ?? 100);
  setLampOn(child['is_lamp_on'] as bool? ?? false);
}

TaskGroupStatus taskGroupStatusFromApi(String status) {
  switch (status) {
    case 'tasks_completed':
      return TaskGroupStatus.tasksCompleted;
    case 'quiz_passed':
      return TaskGroupStatus.quizPassed;
    case 'reward_claimed':
      return TaskGroupStatus.rewardClaimed;
    default:
      return TaskGroupStatus.active;
  }
}

QuizQuestion quizQuestionFromJson(Map<String, dynamic> json) {
  final optionsJson = json['options'] as List? ?? [];
  return QuizQuestion(
    id: json['id'].toString(),
    text: json['question_text'] as String? ?? '',
    options: optionsJson
        .map((o) => QuizOption(
              id: (o as Map<String, dynamic>)['id'].toString(),
              text: o['option_text'] as String? ?? '',
              isCorrect: o['is_correct'] as bool? ?? false,
            ))
        .toList(),
  );
}

GiftSlot giftSlotFromJson(Map<String, dynamic> json) {
  return GiftSlot(
    id: json['id'].toString(),
    slotNumber: _readInt(json['slot_number']),
    giftTitle: json['gift_title'] as String?,
    giftDescription: json['gift_description'] as String?,
    giftImageUrl: json['gift_image_url'] as String?,
  );
}

TaskGroup? taskGroupFromJson(Map<String, dynamic>? json) {
  if (json == null) return null;

  try {
    final tasksJson = json['tasks'] as List? ?? [];
    final questionsJson = json['questions'] as List? ?? [];
    final slotsJson = json['gift_slots'] as List? ?? [];

    return TaskGroup(
      id: json['id'].toString(),
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      status: taskGroupStatusFromApi(json['status'] as String? ?? 'active'),
      childId: json['child_id']?.toString() ?? '',
      childName: json['child_name'] as String?,
      tasks: tasksJson
          .map((t) => taskFromJson(t as Map<String, dynamic>))
          .toList(),
      questions: questionsJson
          .map((q) => quizQuestionFromJson(q as Map<String, dynamic>))
          .toList(),
      giftSlots: slotsJson
          .map((s) => giftSlotFromJson(s as Map<String, dynamic>))
          .toList(),
      totalTasks: json['total_tasks'] == null
          ? null
          : _readInt(json['total_tasks']),
      completedTasks: json['completed_tasks'] == null
          ? null
          : _readInt(json['completed_tasks']),
    );
  } catch (_) {
    return null;
  }
}

ChildGiftPrize childGiftPrizeFromJson(Map<String, dynamic> json) {
  return ChildGiftPrize(
    id: json['id'].toString(),
    taskGroupId: json['task_group_id']?.toString() ?? '',
    taskGroupTitle: json['task_group_title'] as String?,
    childId: json['child_id']?.toString() ?? '',
    childName: json['child_name'] as String?,
    slotNumber: _readInt(json['slot_number']),
    giftTitle: json['gift_title'] as String?,
    giftDescription: json['gift_description'] as String?,
    giftImageUrl: json['gift_image_url'] as String?,
    selectedAt: json['selected_at'] != null
        ? DateTime.tryParse(json['selected_at'] as String)
        : null,
  );
}
