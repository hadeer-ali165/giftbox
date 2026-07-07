import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/widgets/common/flat_background.dart';
import 'package:gift_box/widgets/common/gift_prize_tile.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

class ChildGiftStoreScreen extends StatefulWidget {
  const ChildGiftStoreScreen({super.key});

  @override
  State<ChildGiftStoreScreen> createState() => _ChildGiftStoreScreenState();
}

class _ChildGiftStoreScreenState extends State<ChildGiftStoreScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppScope.of(context).refreshGiftStore();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final l10n = context.l10n;

    return FlatBackground(
      child: SafeArea(
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            final prizes = controller.giftPrizes;

            return RefreshIndicator(
              onRefresh: controller.refreshGiftStore,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    l10n.giftStoreTitle,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.childGiftStoreSubtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textMuted,
                        ),
                  ),
                  const SizedBox(height: 20),
                  if (prizes.isEmpty)
                    GlassCard(
                      child: Column(
                        children: [
                          Icon(
                            Icons.storefront_outlined,
                            size: 48,
                            color: AppColors.neonPurple.withValues(alpha: 0.7),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            l10n.giftStoreEmpty,
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: AppColors.textMuted),
                          ),
                        ],
                      ),
                    )
                  else
                    ...prizes.map(
                      (prize) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: GiftPrizeTile(prize: prize),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
