import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/widgets/parent/add_task_group_sheet.dart';
import 'package:gift_box/widgets/parent/add_task_sheet.dart';

Future<void> showAddTaskMenuSheet(BuildContext context) {
  final l10n = context.l10n;

  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.glassBorder),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.task_alt_rounded, color: AppColors.neonCyan),
                title: Text(l10n.addNewTask),
                onTap: () {
                  Navigator.pop(sheetContext);
                  showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) => const AddTaskSheet(),
                  );
                },
              ),
              const Divider(height: 1, color: AppColors.glassBorder),
              ListTile(
                leading: const Icon(Icons.folder_special_rounded, color: AppColors.neonPurple),
                title: Text(l10n.addTaskGroup),
                subtitle: Text(
                  l10n.addTaskGroupMenuHint,
                  style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                ),
                onTap: () {
                  Navigator.pop(sheetContext);
                  showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) => const AddTaskGroupSheet(),
                  );
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}
