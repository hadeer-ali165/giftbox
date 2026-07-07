import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/child_gift_prize.dart';

Future<bool> confirmAndDeleteGift(
  BuildContext context,
  ChildGiftPrize prize,
) async {
  final l10n = context.l10n;
  final giftName = prize.displayTitle.isNotEmpty
      ? prize.displayTitle
      : l10n.giftNumberLabel(prize.slotNumber);

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppColors.surface,
      title: Text(l10n.deleteGiftConfirmTitle),
      content: Text(l10n.deleteGiftConfirmBody(giftName)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.taskDetailsCancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          style: TextButton.styleFrom(foregroundColor: AppColors.neonPink),
          child: Text(l10n.deleteGift),
        ),
      ],
    ),
  );

  if (confirmed != true || !context.mounted) return false;

  final error = await AppScope.of(context).deleteGiftPrize(prize.id);
  if (!context.mounted) return false;

  if (error != null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.giftDeleteFailed)),
    );
    return false;
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(l10n.giftDeletedSuccess)),
  );
  return true;
}
