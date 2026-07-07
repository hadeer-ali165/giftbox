import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/widgets/common/child_avatar.dart';
import 'package:gift_box/widgets/common/flat_background.dart';
import 'package:gift_box/widgets/common/glass_card.dart';
import 'package:gift_box/widgets/dashboard/lamp_widget.dart';
import 'package:gift_box/widgets/parent/lamp_target_setting.dart';
import 'package:gift_box/widgets/parent/parent_child_selector.dart';
import 'package:gift_box/widgets/parent/parent_gift_store_section.dart';

class ParentHomeScreen extends StatefulWidget {
  const ParentHomeScreen({super.key});

  @override
  State<ParentHomeScreen> createState() => _ParentHomeScreenState();
}

class _ParentHomeScreenState extends State<ParentHomeScreen> {
  Future<void> _toggleLamp() async {
    final error = await AppScope.of(context).toggleLamp();
    if (!mounted || error == null) return;
    _showError(error);
  }

  Future<void> _saveLampTarget(int points) async {
    final error = await AppScope.of(context).setLampTargetPoints(points);
    if (!mounted) return;
    if (error != null) {
      _showError(error);
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.lampTargetUpdated)),
    );
  }

  void _showError(String error) {
    final l10n = context.l10n;
    final message = error == 'unauthenticated' || error == 'Unauthenticated.'
        ? l10n.sessionExpired
        : error == 'lamp_failed'
            ? l10n.lampActionFailed
            : error;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final l10n = context.l10n;
        final lampPercent = (controller.lampProgress * 100).round();

        return FlatBackground(
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.parentDashboard,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.parentSubtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textMuted,
                        ),
                  ),
                  if (controller.children.length > 1) ...[
                    const SizedBox(height: 16),
                    ParentChildSelector(
                      children: controller.children,
                      activeChildId: controller.activeChild?.id,
                      onSelected: (id) async {
                        final error =
                            await AppScope.of(context).selectActiveChild(id);
                        if (!mounted || error == null) return;
                        _showError(error);
                      },
                    ),
                  ],
                  const SizedBox(height: 24),
              GlassCard(
                borderColor: AppColors.neonPurple.withValues(alpha: 0.3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ChildAvatar(
                          name: controller.activeChildName,
                          avatarPath: controller.activeChildAvatarPath,
                          size: 52,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.activeChildName,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              Text(
                                l10n.dailySummary,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: AppColors.textMuted),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _StatTile(
                            label: l10n.currentPoints,
                            value: '${controller.currentPoints}',
                            icon: Icons.stars_rounded,
                            color: AppColors.neonCyan,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatTile(
                            label: l10n.lampLighting,
                            value: l10n.percentValue(lampPercent),
                            icon: Icons.lightbulb_rounded,
                            color: AppColors.lampGlow,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: controller.lampProgress,
                        minHeight: 8,
                        backgroundColor: AppColors.lampOff,
                        color: AppColors.neonPurple,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              LampWidget(
                currentPoints: controller.currentPoints,
                targetPoints: controller.lampTargetPoints,
                isPoweredOn: controller.isLampOn,
                onTogglePower: _toggleLamp,
              ),
              const SizedBox(height: 16),
              LampTargetSetting(
                currentTarget: controller.lampTargetPoints,
                onSave: _saveLampTarget,
              ),
              const SizedBox(height: 24),
              ParentGiftStoreSection(prizes: controller.giftPrizes),
            ],
          ),
        ),
      ),
    );
      },
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 11,
                  color: AppColors.textMuted,
                ),
          ),
        ],
      ),
    );
  }
}
