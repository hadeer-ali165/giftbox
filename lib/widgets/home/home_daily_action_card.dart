import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

class HomeDailyActionCard extends StatelessWidget {
  const HomeDailyActionCard({
    super.key,
    this.onExplore,
  });

  final VoidCallback? onExplore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      borderRadius: 22,
      borderColor: AppColors.neonPurple.withValues(alpha: 0.22),
      onTap: onExplore,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          children: [
            const _ClipboardIllustration(),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.dailyActionTitle,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.dailyActionSubtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onExplore,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                decoration: BoxDecoration(
                  color: AppColors.neonPurple,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.neonPurple.withValues(alpha: 0.35),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.exploreNow,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                    const Icon(
                      Icons.chevron_left_rounded,
                      color: AppColors.textPrimary,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ClipboardIllustration extends StatelessWidget {
  const _ClipboardIllustration();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.neonPurple.withValues(alpha: 0.35),
            AppColors.neonPink.withValues(alpha: 0.2),
          ],
        ),
        border: Border.all(
          color: AppColors.neonPurple.withValues(alpha: 0.35),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.neonPurple.withValues(alpha: 0.2),
            blurRadius: 12,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.assignment_rounded,
            color: AppColors.neonPurple.withValues(alpha: 0.9),
            size: 30,
          ),
          Positioned(
            bottom: 8,
            right: 8,
            child: Icon(
              Icons.edit_rounded,
              color: AppColors.neonPink.withValues(alpha: 0.9),
              size: 14,
            ),
          ),
        ],
      ),
    );
  }
}
