import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/task.dart';
import 'package:gift_box/services/task_icon_mapper.dart';
import 'package:gift_box/widgets/common/glass_card.dart';
import 'package:gift_box/widgets/parent/task_icon_picker.dart';

class AddTaskSheet extends StatefulWidget {
  const AddTaskSheet({super.key});

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final _titleController = TextEditingController();
  final _pointsController = TextEditingController(text: '5');
  TaskCategory _category = TaskCategory.positive;
  String _iconKey = 'star';

  @override
  void dispose() {
    _titleController.dispose();
    _pointsController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final title = _titleController.text.trim();
    final points = int.tryParse(_pointsController.text.trim()) ?? 0;
    if (title.isEmpty || points <= 0) return;

    await AppScope.of(context).addTask(
      title: title,
      points: points,
      category: _category,
      description: context.l10n.newTaskFromParent,
      iconKey: _iconKey,
    );
    if (!context.mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.88;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom + 16,
        left: 16,
        right: 16,
        top: 16,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: GlassCard(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          borderRadius: 24,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
            Text(
              l10n.addNewTask,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: InputDecoration(
                labelText: l10n.taskTitleLabel,
                labelStyle: const TextStyle(color: AppColors.textMuted),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _pointsController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: InputDecoration(
                labelText: l10n.pointsLabel,
                labelStyle: const TextStyle(color: AppColors.textMuted),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.taskType,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: Text(l10n.positiveChip),
                    selected: _category == TaskCategory.positive,
                    onSelected: (_) => setState(() {
                      _category = TaskCategory.positive;
                      if (_iconKey == 'flag') {
                        _iconKey = defaultTaskIconKey(needsFocus: false);
                      }
                    }),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ChoiceChip(
                    label: Text(l10n.focusChip),
                    selected: _category == TaskCategory.needsFocus,
                    onSelected: (_) => setState(() {
                      _category = TaskCategory.needsFocus;
                      if (_iconKey == 'star') {
                        _iconKey = defaultTaskIconKey(needsFocus: true);
                      }
                    }),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              l10n.taskIconLabel,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
            const SizedBox(height: 8),
            TaskIconPicker(
              selectedKey: _iconKey,
              onSelected: (key) => setState(() => _iconKey = key),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submit,
              child: Text(l10n.saveTask),
            ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
