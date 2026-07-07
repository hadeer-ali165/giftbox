import 'package:flutter/material.dart';

enum TaskCategory {
  positive,
  needsFocus,
}

enum TaskStatus {
  active,
  pendingApproval,
  completed,
}

class Task {
  const Task({
    required this.id,
    required this.title,
    required this.points,
    required this.description,
    required this.icon,
    required this.category,
    this.status = TaskStatus.active,
    this.taskGroupId,
  });

  final String id;
  final String title;
  final int points;
  final String description;
  final IconData icon;
  final TaskCategory category;
  final TaskStatus status;
  final String? taskGroupId;

  bool get isCompleted => status == TaskStatus.completed;
  bool get isPendingApproval => status == TaskStatus.pendingApproval;

  Task copyWith({
    String? id,
    String? title,
    int? points,
    String? description,
    IconData? icon,
    TaskCategory? category,
    TaskStatus? status,
    String? taskGroupId,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      points: points ?? this.points,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      category: category ?? this.category,
      status: status ?? this.status,
      taskGroupId: taskGroupId ?? this.taskGroupId,
    );
  }
}
