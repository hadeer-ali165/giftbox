import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/task.dart';
import 'package:gift_box/widgets/common/flat_background.dart';
import 'package:gift_box/widgets/common/primary_action_button.dart';
import 'package:gift_box/widgets/points/points_profile_header.dart';
import 'package:gift_box/widgets/points/task_grid_card.dart';

class PointsScreen extends StatefulWidget {
  const PointsScreen({
    super.key,
    required this.childName,
    this.avatarPath,
    required this.currentPoints,
    required this.isLampOn,
    required this.tasks,
    required this.onCompleteTask,
    this.onTurnOffLamp,
  });

  final String childName;
  final String? avatarPath;
  final int currentPoints;
  final bool isLampOn;
  final List<Task> tasks;
  final ValueChanged<String> onCompleteTask;
  final VoidCallback? onTurnOffLamp;

  @override
  State<PointsScreen> createState() => _PointsScreenState();
}

class _PointsScreenState extends State<PointsScreen>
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

  List<Task> _tasksFor(TaskCategory category) =>
      widget.tasks.where((t) => t.category == category).toList();

  @override
  Widget build(BuildContext context) {
    return FlatBackground(
      child: SafeArea(
        child: Column(
          children: [
            PointsProfileHeader(
              childName: widget.childName,
              avatarPath: widget.avatarPath,
              currentPoints: widget.currentPoints,
            ),
            _PointsTabBar(controller: _tabController),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _TaskGridView(
                    tasks: _tasksFor(TaskCategory.positive),
                    onCompleteTask: widget.onCompleteTask,
                  ),
                  _TaskGridView(
                    tasks: _tasksFor(TaskCategory.needsFocus),
                    onCompleteTask: widget.onCompleteTask,
                  ),
                ],
              ),
            ),
            if (widget.isLampOn && widget.onTurnOffLamp != null)
              PrimaryActionButton(
                label: context.l10n.turnOffLamp,
                icon: Icons.lightbulb_rounded,
                onPressed: widget.onTurnOffLamp!,
              ),
          ],
        ),
      ),
    );
  }
}

class _PointsTabBar extends StatelessWidget {
  const _PointsTabBar({required this.controller});

  final TabController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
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
            Tab(text: context.l10n.pointsTabPositive),
            Tab(text: context.l10n.pointsTabFocus),
          ],
        ),
      ),
    );
  }
}

class _TaskGridView extends StatelessWidget {
  const _TaskGridView({
    required this.tasks,
    required this.onCompleteTask,
  });

  final List<Task> tasks;
  final ValueChanged<String> onCompleteTask;

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return Center(
        child: Text(
          context.l10n.noTasksInSection,
          style: const TextStyle(color: AppColors.textMuted),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.82,
      ),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return TaskGridCard(
          task: task,
          onTap: () => onCompleteTask(task.id),
        );
      },
    );
  }
}
