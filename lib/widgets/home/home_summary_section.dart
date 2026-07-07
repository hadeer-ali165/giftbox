import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

class HomeSummarySection extends StatelessWidget {
  const HomeSummarySection({
    super.key,
    required this.points,
    required this.completedTasks,
    required this.readyRewards,
    this.onViewAll,
  });

  final int points;
  final int completedTasks;
  final int readyRewards;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.auto_awesome_rounded,
              color: AppColors.neonPurple,
              size: 18,
            ),
            const SizedBox(width: 6),
            Text(
              l10n.summaryTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const Spacer(),
            GestureDetector(
              onTap: onViewAll,
              child: Row(
                children: [
                  Text(
                    l10n.viewAll,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 13,
                          color: AppColors.neonPurple,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.neonPurple.withValues(alpha: 0.9),
                    size: 18,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _SummaryCard(
                icon: Icons.card_giftcard_rounded,
                iconColor: AppColors.neonPurple,
                value: '$readyRewards',
                label: l10n.rewardsReady,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _SummaryCard(
                icon: Icons.local_fire_department_rounded,
                iconColor: AppColors.neonPink,
                value: '$completedTasks',
                label: l10n.tasksCompleted,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _SummaryCard(
                icon: Icons.military_tech_rounded,
                iconColor: AppColors.neonPurple,
                value: '$points',
                label: l10n.points,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
      borderRadius: 18,
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 26),
          const SizedBox(height: 10),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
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
