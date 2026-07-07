import 'package:flutter/material.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/task.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

class TaskGridCard extends StatelessWidget {
  const TaskGridCard({
    super.key,
    required this.task,
    required this.onTap,
  });

  final Task task;
  final VoidCallback onTap;

  Color get _pointsColor => task.category == TaskCategory.positive
      ? AppColors.neonCyan
      : AppColors.warning;

  bool get _isDisabled => task.isCompleted || task.isPendingApproval;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(10),
      borderRadius: 16,
      borderColor: task.isCompleted
          ? AppColors.success.withValues(alpha: 0.35)
          : task.isPendingApproval
              ? AppColors.warning.withValues(alpha: 0.35)
              : AppColors.glassBorder,
      onTap: _isDisabled ? null : onTap,
      child: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 8),
              Icon(
                task.icon,
                size: 36,
                color: _isDisabled ? AppColors.textMuted : AppColors.textPrimary,
              ),
              const SizedBox(height: 10),
              Text(
                task.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: _isDisabled
                          ? AppColors.textMuted
                          : AppColors.textPrimary,
                      decoration:
                          task.isCompleted ? TextDecoration.lineThrough : null,
                    ),
              ),
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              decoration: BoxDecoration(
                color: _pointsColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: _pointsColor.withValues(alpha: 0.5),
                ),
              ),
              child: Text(
                '+${task.points}',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: _isDisabled ? AppColors.textMuted : _pointsColor,
                ),
              ),
            ),
          ),
          if (task.isCompleted)
            const Positioned(
              bottom: 0,
              left: 0,
              child: Icon(
                Icons.check_circle_rounded,
                size: 16,
                color: AppColors.success,
              ),
            ),
          if (task.isPendingApproval)
            const Positioned(
              bottom: 0,
              left: 0,
              child: Icon(
                Icons.hourglass_top_rounded,
                size: 16,
                color: AppColors.warning,
              ),
            ),
        ],
      ),
    );
  }
}
