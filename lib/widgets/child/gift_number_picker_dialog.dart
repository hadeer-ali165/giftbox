import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/gift_slot.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

Future<int?> showGiftNumberPickerDialog(
  BuildContext context, {
  required List<GiftSlot> slots,
}) {
  return showDialog<int>(
    context: context,
    builder: (context) {
      final l10n = context.l10n;
      final sorted = [...slots]
        ..sort((a, b) => a.slotNumber.compareTo(b.slotNumber));

      return AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.pickGiftNumberTitle),
        content: Text(
          l10n.pickGiftNumberHint,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textMuted,
              ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: sorted.map((slot) {
              return InkWell(
                onTap: () => Navigator.pop(context, slot.slotNumber),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.neonPurple.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.neonPurple.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Text(
                    '${slot.slotNumber}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.neonPurple,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      );
    },
  );
}

Future<void> showGiftRevealDialog(
  BuildContext context, {
  required int slotNumber,
  String? giftTitle,
  String? giftDescription,
  String? giftImageUrl,
}) {
  final l10n = context.l10n;
  final hasTitle = giftTitle != null && giftTitle.isNotEmpty;
  final hasImage = giftImageUrl != null && giftImageUrl.isNotEmpty;

  return showDialog<void>(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.giftRevealedTitle),
        content: GlassCard(
          borderColor: AppColors.neonCyan.withValues(alpha: 0.4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.giftNumberLabel(slotNumber),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.neonPurple,
                    ),
              ),
              const SizedBox(height: 12),
              if (hasImage)
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.network(
                    giftImageUrl!,
                    height: 140,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.broken_image_outlined,
                      size: 48,
                      color: AppColors.textMuted,
                    ),
                  ),
                )
              else
                Icon(
                  Icons.card_giftcard_rounded,
                  size: 48,
                  color: AppColors.neonCyan.withValues(alpha: 0.9),
                ),
              if (hasTitle) ...[
                const SizedBox(height: 12),
                Text(
                  giftTitle!,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
              if (giftDescription != null && giftDescription.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  giftDescription,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textMuted,
                      ),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.giftRevealClose),
          ),
        ],
      );
    },
  );
}
