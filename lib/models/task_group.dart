import 'package:gift_box/models/gift_slot.dart';
import 'package:gift_box/models/quiz_question.dart';
import 'package:gift_box/models/task.dart';

enum TaskGroupStatus {
  active,
  tasksCompleted,
  quizPassed,
  rewardClaimed,
}

class TaskGroup {
  const TaskGroup({
    required this.id,
    required this.title,
    this.description,
    required this.status,
    required this.childId,
    this.childName,
    this.tasks = const [],
    this.questions = const [],
    this.giftSlots = const [],
    this.totalTasks,
    this.completedTasks,
  });

  final String id;
  final String title;
  final String? description;
  final TaskGroupStatus status;
  final String childId;
  final String? childName;
  final List<Task> tasks;
  final List<QuizQuestion> questions;
  final List<GiftSlot> giftSlots;
  final int? totalTasks;
  final int? completedTasks;

  bool get areAllTasksCompleted {
    if (tasks.isNotEmpty) {
      return tasks.every((t) => t.isCompleted);
    }
    return totalTasks != null &&
        completedTasks != null &&
        totalTasks! > 0 &&
        completedTasks == totalTasks;
  }

  bool get isQuizAvailable =>
      status == TaskGroupStatus.tasksCompleted ||
      (status == TaskGroupStatus.active && areAllTasksCompleted);
  bool get isGiftPickAvailable => status == TaskGroupStatus.quizPassed;
  bool get hasActiveProgress =>
      status == TaskGroupStatus.active ||
      status == TaskGroupStatus.tasksCompleted ||
      status == TaskGroupStatus.quizPassed;
}
