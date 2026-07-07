import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/task.dart';

Future<String?> showTaskDetailsDialog(
  BuildContext context, {
  required Task task,
}) {
  return showDialog<String>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => _TaskDetailsDialog(task: task),
  );
}

class _TaskDetailsDialog extends StatefulWidget {
  const _TaskDetailsDialog({required this.task});

  final Task task;

  @override
  State<_TaskDetailsDialog> createState() => _TaskDetailsDialogState();
}

class _TaskDetailsDialogState extends State<_TaskDetailsDialog> {
  String? _selected;

  void _submit(String value) {
    Navigator.pop(context, value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: AppColors.neonPurple.withValues(alpha: 0.35)),
      ),
      title: Row(
        children: [
          Icon(
            widget.task.icon,
            color: AppColors.neonPurple,
            size: 24,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l10n.taskDetailsDialogTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.task.title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.neonCyan,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.taskDetailsDialogSubtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMuted,
                ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _ChoiceButton(
                  icon: Icons.check_rounded,
                  label: l10n.taskDetailsChoiceYes,
                  isSelected: _selected == l10n.taskDetailsChoiceYes,
                  color: AppColors.success,
                  onTap: () {
                    setState(() => _selected = l10n.taskDetailsChoiceYes);
                    _submit(l10n.taskDetailsChoiceYes);
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ChoiceButton(
                  icon: Icons.close_rounded,
                  label: l10n.taskDetailsChoiceNo,
                  isSelected: _selected == l10n.taskDetailsChoiceNo,
                  color: AppColors.neonPink,
                  onTap: () {
                    setState(() => _selected = l10n.taskDetailsChoiceNo);
                    _submit(l10n.taskDetailsChoiceNo);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.taskDetailsCancel),
        ),
      ],
    );
  }
}

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: isSelected
                ? color.withValues(alpha: 0.2)
                : AppColors.background.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected
                  ? color.withValues(alpha: 0.7)
                  : AppColors.glassBorder,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 36, color: color),
              const SizedBox(height: 8),
              Text(
                label,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
