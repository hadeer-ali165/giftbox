import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/task_group.dart';
import 'package:gift_box/widgets/common/flat_background.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

class TaskGroupQuizScreen extends StatefulWidget {
  const TaskGroupQuizScreen({
    super.key,
    required this.group,
  });

  final TaskGroup group;

  @override
  State<TaskGroupQuizScreen> createState() => _TaskGroupQuizScreenState();
}

class _TaskGroupQuizScreenState extends State<TaskGroupQuizScreen> {
  final _answers = <String, String>{};
  bool _submitting = false;

  Future<void> _submit() async {
    final l10n = context.l10n;
    if (_answers.length != widget.group.questions.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.quizAnswerAll)),
      );
      return;
    }

    setState(() => _submitting = true);
    final error =
        await AppScope.of(context).submitTaskGroupQuiz(_answers);
    if (!mounted) return;
    setState(() => _submitting = false);

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.quizWrongAnswers)),
      );
      return;
    }

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l10n.quizTitle),
      ),
      body: FlatBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.group.title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l10n.quizSubtitle,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.textMuted,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  itemCount: widget.group.questions.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final question = widget.group.questions[index];
                    return GlassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${index + 1}. ${question.text}',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 12),
                          ...question.options.map((option) {
                            return RadioListTile<String>(
                              value: option.id,
                              groupValue: _answers[question.id],
                              onChanged: (v) {
                                if (v != null) {
                                  setState(() => _answers[question.id] = v);
                                }
                              },
                              title: Text(option.text),
                              activeColor: AppColors.neonPurple,
                            );
                          }),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submitting ? null : _submit,
                    child: _submitting
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.quizSubmit),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
