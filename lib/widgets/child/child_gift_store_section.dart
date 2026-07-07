import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/child_gift_prize.dart';
import 'package:gift_box/widgets/common/gift_prize_tile.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

class ChildGiftStoreSection extends StatelessWidget {
  const ChildGiftStoreSection({
    super.key,
    required this.prizes,
  });

  final List<ChildGiftPrize> prizes;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (prizes.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.giftStoreTitle,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 6),
        Text(
          l10n.childGiftStoreSubtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textMuted,
              ),
        ),
        const SizedBox(height: 10),
        ...prizes.take(3).map(
              (p) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: GiftPrizeTile(prize: p, compact: true),
              ),
            ),
        if (prizes.length > 3)
          GlassCard(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
            child: Text(
              l10n.moreGiftsCount(prizes.length - 3),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textMuted,
                  ),
            ),
          ),
      ],
    );
  }
}
