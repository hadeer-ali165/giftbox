import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/child_gift_prize.dart';
import 'package:gift_box/widgets/common/gift_prize_tile.dart';
import 'package:gift_box/widgets/common/glass_card.dart';
import 'package:gift_box/widgets/parent/delete_gift_dialog.dart';

class ParentGiftStoreSection extends StatelessWidget {
  const ParentGiftStoreSection({
    super.key,
    required this.prizes,
    this.showTitle = true,
  });

  final List<ChildGiftPrize> prizes;
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) ...[
          Text(
            l10n.giftStoreTitle,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 6),
          Text(
            l10n.giftStoreSubtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMuted,
                ),
          ),
          const SizedBox(height: 12),
        ],
        if (prizes.isEmpty)
          GlassCard(
            child: Text(
              l10n.giftStoreEmpty,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMuted,
                  ),
            ),
          )
        else
          ...prizes.map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GiftPrizeTile(
                prize: p,
                onDelete: () => confirmAndDeleteGift(context, p),
              ),
            ),
          ),
      ],
    );
  }
}
