import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final isArabic = controller.locale.languageCode == 'ar';

    if (compact) {
      return GlassCard(
        padding: const EdgeInsets.all(3),
        borderRadius: 12,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LangChip(
              label: 'ع',
              isSelected: isArabic,
              compact: true,
              onTap: () => controller.setLocale(const Locale('ar')),
            ),
            _LangChip(
              label: 'EN',
              isSelected: !isArabic,
              compact: true,
              onTap: () => controller.setLocale(const Locale('en')),
            ),
          ],
        ),
      );
    }

    return GlassCard(
      padding: const EdgeInsets.all(4),
      borderRadius: 14,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _LangChip(
            label: context.l10n.languageArabic,
            isSelected: isArabic,
            onTap: () => controller.setLocale(const Locale('ar')),
          ),
          _LangChip(
            label: context.l10n.languageEnglish,
            isSelected: !isArabic,
            onTap: () => controller.setLocale(const Locale('en')),
          ),
        ],
      ),
    );
  }
}

class _LangChip extends StatelessWidget {
  const _LangChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.compact = false,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 10 : 14,
          vertical: compact ? 6 : 8,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(compact ? 8 : 10),
          color: isSelected
              ? AppColors.neonCyan.withValues(alpha: 0.2)
              : Colors.transparent,
          border: isSelected
              ? Border.all(color: AppColors.neonCyan.withValues(alpha: 0.45))
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: compact ? 12 : 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            color: isSelected ? AppColors.neonCyan : AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}
