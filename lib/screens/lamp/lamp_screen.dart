import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/widgets/common/flat_background.dart';
import 'package:gift_box/widgets/dashboard/lamp_widget.dart';

class LampScreen extends StatelessWidget {
  const LampScreen({
    super.key,
    this.onTurnOffLamp,
  });

  final VoidCallback? onTurnOffLamp;

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final l10n = context.l10n;

    return FlatBackground(
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.lampTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 6),
              Text(
                l10n.lampScreenSubtitle,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textMuted,
                    ),
              ),
              const SizedBox(height: 24),
              LampWidget(
                currentPoints: controller.currentPoints,
                targetPoints: controller.lampTargetPoints,
                isPoweredOn: controller.isLampOn,
                onTogglePower: controller.isLampOn ? onTurnOffLamp : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}