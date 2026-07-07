import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/task.dart';
import 'package:gift_box/services/api_mappers.dart';
import 'package:gift_box/services/gift_image_helper.dart';
import 'package:gift_box/services/task_icon_mapper.dart';
import 'package:gift_box/widgets/common/glass_card.dart';
import 'package:gift_box/widgets/parent/task_icon_picker.dart';
import 'package:image_picker/image_picker.dart';

class AddTaskGroupSheet extends StatefulWidget {
  const AddTaskGroupSheet({super.key});

  @override
  State<AddTaskGroupSheet> createState() => _AddTaskGroupSheetState();
}

class _TaskDraft {
  _TaskDraft()
      : titleController = TextEditingController(),
        pointsController = TextEditingController(text: '5'),
        category = TaskCategory.positive;

  final TextEditingController titleController;
  final TextEditingController pointsController;
  TaskCategory category;
  String? iconKey;

  String get resolvedIconKey {
    final key = iconKey;
    return key == null || key.isEmpty ? 'star' : key;
  }

  void dispose() {
    titleController.dispose();
    pointsController.dispose();
  }
}

class _QuestionDraft {
  _QuestionDraft() : textController = TextEditingController();

  final TextEditingController textController;
  final List<TextEditingController> optionControllers = [
    TextEditingController(),
    TextEditingController(),
  ];
  int correctIndex = 0;

  void dispose() {
    textController.dispose();
    for (final c in optionControllers) {
      c.dispose();
    }
  }
}

class _GiftSlotDraft {
  _GiftSlotDraft(this.number) : titleController = TextEditingController();

  final int number;
  final TextEditingController titleController;
  String? imagePath;

  void dispose() => titleController.dispose();
}

class _AddTaskGroupSheetState extends State<AddTaskGroupSheet> {
  final _titleController = TextEditingController();
  final _tasks = [_TaskDraft()];
  final _questions = [_QuestionDraft()];
  final _giftSlots = [
    _GiftSlotDraft(1),
    _GiftSlotDraft(2),
    _GiftSlotDraft(3),
  ];
  bool _saving = false;
  final _imagePicker = ImagePicker();

  @override
  void dispose() {
    _titleController.dispose();
    for (final t in _tasks) {
      t.dispose();
    }
    for (final q in _questions) {
      q.dispose();
    }
    for (final s in _giftSlots) {
      s.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    final tasks = <Map<String, dynamic>>[];
    for (final t in _tasks) {
      final taskTitle = t.titleController.text.trim();
      final points = int.tryParse(t.pointsController.text.trim()) ?? 0;
      if (taskTitle.isEmpty || points <= 0) {
        _showError(l10n.taskGroupValidationError);
        return;
      }
      tasks.add({
        'title': taskTitle,
        'points': points,
        'type': taskTypeToApi(t.category),
        'icon_key': t.resolvedIconKey,
      });
    }

    final questions = <Map<String, dynamic>>[];
    for (final q in _questions) {
      final text = q.textController.text.trim();
      if (text.isEmpty) {
        _showError(l10n.taskGroupValidationError);
        return;
      }
      final options = <Map<String, dynamic>>[];
      for (var i = 0; i < q.optionControllers.length; i++) {
        final optText = q.optionControllers[i].text.trim();
        if (optText.isEmpty) {
          _showError(l10n.taskGroupValidationError);
          return;
        }
        options.add({
          'option_text': optText,
          'is_correct': i == q.correctIndex,
        });
      }
      questions.add({
        'question_text': text,
        'options': options,
      });
    }

    final slots = <Map<String, dynamic>>[];
    for (final s in _giftSlots) {
      final giftTitle = s.titleController.text.trim();
      final hasTitle = giftTitle.isNotEmpty;
      final hasImage = s.imagePath != null;
      if (!hasTitle && !hasImage) {
        _showError(l10n.giftSlotNeedsNameOrImage);
        return;
      }

      String? imageBase64;
      if (hasImage) {
        imageBase64 = await imageFileToBase64(s.imagePath!);
      }

      slots.add({
        'slot_number': s.number,
        if (hasTitle) 'gift_title': giftTitle,
        if (imageBase64 != null) 'gift_image_base64': imageBase64,
      });
    }

    setState(() => _saving = true);
    final error = await AppScope.of(context).createTaskGroup(
      title: title,
      tasks: tasks,
      questions: questions,
      giftSlots: slots,
    );
    if (!mounted) return;
    setState(() => _saving = false);

    if (error != null) {
      _showError(error);
      return;
    }

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.taskGroupCreated)),
    );
  }

  Future<void> _pickGiftImage(_GiftSlotDraft slot) async {
    try {
      final image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 80,
      );
      if (image == null || !mounted) return;
      setState(() => slot.imagePath = image.path);
    } catch (_) {
      if (!mounted) return;
      _showError(context.l10n.pluginRestartRequired);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.92;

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.addTaskGroup,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                l10n.addTaskGroupHint,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textMuted,
                    ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        controller: _titleController,
                        style: const TextStyle(color: AppColors.textPrimary),
                        decoration: InputDecoration(
                          labelText: l10n.taskGroupTitleLabel,
                          labelStyle: const TextStyle(color: AppColors.textMuted),
                        ),
                      ),
                      const SizedBox(height: 20),
                      _SectionHeader(
                        title: l10n.taskGroupTasksSection,
                        onAdd: () => setState(() => _tasks.add(_TaskDraft())),
                      ),
                      ..._tasks.asMap().entries.map((e) => _TaskRow(
                            index: e.key,
                            draft: e.value,
                            canRemove: _tasks.length > 1,
                            onRemove: () => setState(() {
                              e.value.dispose();
                              _tasks.removeAt(e.key);
                            }),
                            onIconChanged: (key) =>
                                setState(() => e.value.iconKey = key),
                            onCategoryChanged: (category) => setState(() {
                              e.value.category = category;
                              if (category == TaskCategory.positive &&
                                  e.value.resolvedIconKey == 'flag') {
                                e.value.iconKey =
                                    defaultTaskIconKey(needsFocus: false);
                              } else if (category == TaskCategory.needsFocus &&
                                  e.value.resolvedIconKey == 'star') {
                                e.value.iconKey =
                                    defaultTaskIconKey(needsFocus: true);
                              }
                            }),
                          )),
                      const SizedBox(height: 20),
                      _SectionHeader(
                        title: l10n.taskGroupQuizSection,
                        onAdd: () =>
                            setState(() => _questions.add(_QuestionDraft())),
                      ),
                      ..._questions.asMap().entries.map((e) => _QuestionBlock(
                            index: e.key,
                            draft: e.value,
                            canRemove: _questions.length > 1,
                            onRemove: () => setState(() {
                              e.value.dispose();
                              _questions.removeAt(e.key);
                            }),
                            onChanged: () => setState(() {}),
                          )),
                      const SizedBox(height: 20),
                      _SectionHeader(title: l10n.taskGroupGiftsSection),
                      Text(
                        l10n.taskGroupGiftsHint,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textMuted,
                            ),
                      ),
                      const SizedBox(height: 8),
                      ..._giftSlots.map(
                        (s) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 36,
                                    height: 36,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: AppColors.neonPurple
                                          .withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      '${s.number}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.neonPurple,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: TextField(
                                      controller: s.titleController,
                                      style: const TextStyle(
                                        color: AppColors.textPrimary,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: l10n.giftTitleHint,
                                        hintStyle: const TextStyle(
                                          color: AppColors.textMuted,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  OutlinedButton.icon(
                                    onPressed: () => _pickGiftImage(s),
                                    icon: const Icon(Icons.image_rounded, size: 18),
                                    label: Text(
                                      s.imagePath == null
                                          ? l10n.addGiftImage
                                          : l10n.changeGiftImage,
                                    ),
                                  ),
                                  if (s.imagePath != null) ...[
                                    const SizedBox(width: 8),
                                    IconButton(
                                      onPressed: () =>
                                          setState(() => s.imagePath = null),
                                      icon: const Icon(Icons.close, size: 18),
                                      color: AppColors.textMuted,
                                    ),
                                  ],
                                ],
                              ),
                              if (s.imagePath != null) ...[
                                const SizedBox(height: 8),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.file(
                                    File(s.imagePath!),
                                    width: double.infinity,
                                    height: 80,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _saving ? null : _submit,
                child: _saving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.saveTaskGroup),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.onAdd,
  });

  final String title;
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppColors.neonCyan,
                  ),
            ),
          ),
          if (onAdd != null)
            IconButton(
              icon: const Icon(Icons.add_circle_outline, size: 22),
              color: AppColors.neonPurple,
              onPressed: onAdd,
            ),
        ],
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow({
    required this.index,
    required this.draft,
    required this.canRemove,
    required this.onRemove,
    required this.onIconChanged,
    required this.onCategoryChanged,
  });

  final int index;
  final _TaskDraft draft;
  final bool canRemove;
  final VoidCallback onRemove;
  final ValueChanged<String> onIconChanged;
  final ValueChanged<TaskCategory> onCategoryChanged;

  Future<void> _pickIcon(BuildContext context) async {
    final key = await showTaskIconPickerDialog(
      context,
      selectedKey: draft.resolvedIconKey,
    );
    if (key != null) onIconChanged(key);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              InkWell(
                onTap: () => _pickIcon(context),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.glassBorder),
                  ),
                  child: Icon(
                    taskIconFromKey(draft.resolvedIconKey),
                    color: AppColors.neonPurple,
                    size: 24,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 3,
                child: TextField(
                  controller: draft.titleController,
                  style: const TextStyle(color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    hintText: '${l10n.taskTitleLabel} ${index + 1}',
                    hintStyle: const TextStyle(color: AppColors.textMuted),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 64,
                child: TextField(
                  controller: draft.pointsController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    hintText: l10n.pointsLabel,
                    hintStyle: const TextStyle(color: AppColors.textMuted),
                  ),
                ),
              ),
              if (canRemove)
                IconButton(
                  icon: const Icon(Icons.close, size: 18),
                  color: AppColors.textMuted,
                  onPressed: onRemove,
                ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: Text(l10n.positiveChip),
                  selected: draft.category == TaskCategory.positive,
                  onSelected: (_) =>
                      onCategoryChanged(TaskCategory.positive),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ChoiceChip(
                  label: Text(l10n.focusChip),
                  selected: draft.category == TaskCategory.needsFocus,
                  onSelected: (_) =>
                      onCategoryChanged(TaskCategory.needsFocus),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuestionBlock extends StatelessWidget {
  const _QuestionBlock({
    required this.index,
    required this.draft,
    required this.canRemove,
    required this.onRemove,
    required this.onChanged,
  });

  final int index;
  final _QuestionDraft draft;
  final bool canRemove;
  final VoidCallback onRemove;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${l10n.quizQuestionLabel} ${index + 1}',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
              if (canRemove)
                IconButton(
                  icon: const Icon(Icons.close, size: 18),
                  color: AppColors.textMuted,
                  onPressed: onRemove,
                ),
            ],
          ),
          TextField(
            controller: draft.textController,
            style: const TextStyle(color: AppColors.textPrimary),
            decoration: InputDecoration(
              hintText: l10n.quizQuestionHint,
              hintStyle: const TextStyle(color: AppColors.textMuted),
            ),
          ),
          const SizedBox(height: 8),
          ...draft.optionControllers.asMap().entries.map((e) {
            return RadioListTile<int>(
              value: e.key,
              groupValue: draft.correctIndex,
              onChanged: (v) {
                if (v != null) {
                  draft.correctIndex = v;
                  onChanged();
                }
              },
              title: TextField(
                controller: e.value,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                ),
                decoration: InputDecoration(
                  hintText: '${l10n.quizOptionLabel} ${e.key + 1}',
                  hintStyle: const TextStyle(color: AppColors.textMuted),
                  isDense: true,
                ),
              ),
              activeColor: AppColors.neonPurple,
              contentPadding: EdgeInsets.zero,
            );
          }),
        ],
      ),
    );
  }
}
