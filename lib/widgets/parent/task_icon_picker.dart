import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/services/task_icon_mapper.dart';

/// Opens a dialog to pick a task icon; returns the selected key or null.
Future<String?> showTaskIconPickerDialog(
  BuildContext context, {
  required String selectedKey,
}) {
  var current = selectedKey;

  return showDialog<String>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(context.l10n.taskIconLabel),
        content: SizedBox(
          width: double.maxFinite,
          child: StatefulBuilder(
            builder: (context, setDialogState) {
              return TaskIconPicker(
                selectedKey: current,
                onSelected: (key) => setDialogState(() => current = key),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(dialogContext.l10n.taskDetailsCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, current),
            child: Text(dialogContext.l10n.lampTargetSave),
          ),
        ],
      );
    },
  );
}

class TaskIconPicker extends StatelessWidget {
  const TaskIconPicker({
    super.key,
    required this.selectedKey,
    required this.onSelected,
  });

  final String selectedKey;
  final ValueChanged<String> onSelected;

  static const int _columns = 6;
  static const double _maxHeight = 200;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _maxHeight,
      child: GridView.builder(
        physics: const BouncingScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: _columns,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1,
        ),
        itemCount: taskIconOptions.length,
        itemBuilder: (context, index) {
          final option = taskIconOptions[index];
          final isSelected = option.key == selectedKey;

          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => onSelected(option.key),
              borderRadius: BorderRadius.circular(14),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: isSelected
                      ? AppColors.neonPurple.withValues(alpha: 0.28)
                      : AppColors.glassFill,
                  border: Border.all(
                    color: isSelected
                        ? AppColors.neonPurple
                        : AppColors.glassBorder,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Icon(
                  option.icon,
                  color: isSelected
                      ? AppColors.neonPurple
                      : AppColors.textSecondary,
                  size: 26,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
