import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/task.dart';
import 'package:gift_box/widgets/common/flat_background.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

class ParentTasksScreen extends StatefulWidget {
  const ParentTasksScreen({super.key});

  @override
  State<ParentTasksScreen> createState() => _ParentTasksScreenState();
}

class _ParentTasksScreenState extends State<ParentTasksScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _confirmDeleteTask(Task task) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(l10n.deleteTaskConfirmTitle),
        content: Text(l10n.deleteTaskConfirmBody(task.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.taskDetailsCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.neonPink),
            child: Text(l10n.deleteTask),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final error = await AppScope.of(context).deleteTask(task.id);
    if (!mounted) return;

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.taskDeleteFailed)),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.taskDeletedSuccess)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final l10n = context.l10n;
    final incompleteTasks = controller.tasks
        .where((t) => t.status != TaskStatus.completed)
        .toList();
    final completedTasks = controller.tasks
        .where((t) => t.status == TaskStatus.completed)
        .toList();

    return FlatBackground(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.taskManagement,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.totalTasksCount(controller.tasks.length),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textMuted,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _TasksTabBar(
                controller: _tabController,
                incompleteCount: incompleteTasks.length,
                completedCount: completedTasks.length,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _TasksListView(
                    tasks: incompleteTasks,
                    emptyMessage: l10n.allTasksComplete,
                    onDelete: _confirmDeleteTask,
                  ),
                  _TasksListView(
                    tasks: completedTasks,
                    emptyMessage: l10n.noCompletedTasks,
                    onDelete: _confirmDeleteTask,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TasksTabBar extends StatelessWidget {
  const _TasksTabBar({
    required this.controller,
    required this.incompleteCount,
    required this.completedCount,
  });

  final TabController controller;
  final int incompleteCount;
  final int completedCount;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: TabBar(
        controller: controller,
        indicator: BoxDecoration(
          color: AppColors.neonPurple.withValues(alpha: 0.25),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.neonPurple.withValues(alpha: 0.4),
          ),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: AppColors.textPrimary,
        unselectedLabelColor: AppColors.textMuted,
        labelStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        tabs: [
          Tab(text: l10n.tabIncomplete(incompleteCount)),
          Tab(text: l10n.tabCompleted(completedCount)),
        ],
      ),
    );
  }
}

class _TasksListView extends StatelessWidget {
  const _TasksListView({
    required this.tasks,
    required this.emptyMessage,
    required this.onDelete,
  });

  final List<Task> tasks;
  final String emptyMessage;
  final ValueChanged<Task> onDelete;

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: _EmptySectionMessage(message: emptyMessage),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
      itemCount: tasks.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        return _TaskManagementCard(
          task: tasks[index],
          onDelete: () => onDelete(tasks[index]),
        );
      },
    );
  }
}

class _EmptySectionMessage extends StatelessWidget {
  const _EmptySectionMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Center(
        child: Text(
          message,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textMuted,
              ),
        ),
      ),
    );
  }
}

class _TaskManagementCard extends StatelessWidget {
  const _TaskManagementCard({
    required this.task,
    required this.onDelete,
  });

  final Task task;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isCompleted = task.status == TaskStatus.completed;
    final pointsColor = isCompleted ? AppColors.success : AppColors.neonCyan;

    return GlassCard(
      borderColor: isCompleted
          ? AppColors.success.withValues(alpha: 0.3)
          : task.isPendingApproval
              ? AppColors.warning.withValues(alpha: 0.3)
              : AppColors.glassBorder,
      child: Row(
        children: [
          Icon(
            task.icon,
            color: isCompleted ? AppColors.textMuted : AppColors.neonPurple,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        decoration:
                            isCompleted ? TextDecoration.lineThrough : null,
                        color: isCompleted ? AppColors.textMuted : null,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  _statusLabel(context, task),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: pointsColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              l10n.pointsPlus(task.points),
              style: TextStyle(
                color: pointsColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline_rounded),
            color: AppColors.neonPink.withValues(alpha: 0.85),
            tooltip: l10n.deleteTask,
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }

  String _statusLabel(BuildContext context, Task task) {
    final l10n = context.l10n;

    return switch (task.status) {
      TaskStatus.completed => l10n.statusCompleted,
      TaskStatus.pendingApproval => l10n.statusPendingApproval,
      TaskStatus.active => task.category == TaskCategory.positive
          ? l10n.categoryPositive
          : l10n.categoryNeedsFocus,
    };
  }
}
