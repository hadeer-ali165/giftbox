import 'package:flutter/material.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/child_gift_prize.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

class GiftPrizeTile extends StatelessWidget {
  const GiftPrizeTile({
    super.key,
    required this.prize,
    this.compact = false,
    this.onDelete,
  });

  final ChildGiftPrize prize;
  final bool compact;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final hasImage =
        prize.giftImageUrl != null && prize.giftImageUrl!.isNotEmpty;
    final hasTitle = prize.displayTitle.isNotEmpty;

    return GlassCard(
      borderColor: AppColors.neonCyan.withValues(alpha: 0.3),
      padding: compact
          ? const EdgeInsets.symmetric(vertical: 12, horizontal: 14)
          : const EdgeInsets.all(16),
      child: Row(
        children: [
          _SlotBadge(number: prize.slotNumber),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (hasTitle)
                  Text(
                    prize.displayTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                if (hasImage) ...[
                  if (hasTitle) const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      prize.giftImageUrl!,
                      height: compact ? 72 : 96,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.broken_image_outlined,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                ],
                if (!hasTitle && !hasImage)
                  Text(
                    '—',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                if (prize.taskGroupTitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    prize.taskGroupTitle!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textMuted,
                        ),
                  ),
                ],
              ],
            ),
          ),
          if (!hasImage)
            const Icon(
              Icons.card_giftcard_rounded,
              color: AppColors.neonCyan,
            ),
          if (onDelete != null) ...[
            const SizedBox(width: 4),
            IconButton(
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline_rounded),
              color: AppColors.neonPink.withValues(alpha: 0.85),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ],
      ),
    );
  }
}

class _SlotBadge extends StatelessWidget {
  const _SlotBadge({required this.number});

  final int number;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.neonPurple.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '$number',
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: AppColors.neonPurple,
        ),
      ),
    );
  }
}
