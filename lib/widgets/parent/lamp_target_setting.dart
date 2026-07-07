import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

class LampTargetSetting extends StatefulWidget {
  const LampTargetSetting({
    super.key,
    required this.currentTarget,
    required this.onSave,
  });

  final int currentTarget;
  final ValueChanged<int> onSave;

  static const minPoints = 10;
  static const maxPoints = 500;

  @override
  State<LampTargetSetting> createState() => _LampTargetSettingState();
}

class _LampTargetSettingState extends State<LampTargetSetting> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: '${widget.currentTarget}');
  }

  @override
  void didUpdateWidget(LampTargetSetting oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentTarget != widget.currentTarget &&
        _controller.text != '${widget.currentTarget}') {
      _controller.text = '${widget.currentTarget}';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final value = int.tryParse(_controller.text.trim());
    if (value == null) return;
    final clamped = value.clamp(LampTargetSetting.minPoints, LampTargetSetting.maxPoints);
    widget.onSave(clamped);
    _controller.text = '$clamped';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return GlassCard(
      padding: const EdgeInsets.all(16),
      borderColor: AppColors.neonCyan.withValues(alpha: 0.25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.tune_rounded,
                color: AppColors.neonCyan.withValues(alpha: 0.9),
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.lampTargetTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.lampTargetHint,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMuted,
                  fontSize: 12,
                ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.pointsLabel,
                    suffixText: l10n.pointUnit,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(88, 48),
                ),
                child: Text(l10n.lampTargetSave),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
