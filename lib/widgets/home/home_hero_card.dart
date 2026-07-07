import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

class HomeHeroCard extends StatelessWidget {
  const HomeHeroCard({
    super.key,
    required this.childName,
  });

  final String childName;

  static const double _giftImageSize = 190;
  static const double _textImageGap = 24;
  static const double _imageLayoutSlot = 82;
  static const double _textImagePadding = 16;
  static const double _imageOuterOffset = 16;
  static const double _imageVisualScale = 1.12;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _giftImageSize),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          GlassCard(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 18, 14, 18),
            borderRadius: 24,
            borderColor: AppColors.neonPurple.withValues(alpha: 0.28),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(
                      end: _textImagePadding,
                    ),
                    child: _HeroText(childName: childName),
                  ),
                ),
                const SizedBox(width: _textImageGap),
                const SizedBox(width: _imageLayoutSlot),
              ],
            ),
          ),
          PositionedDirectional(
            end: -_imageOuterOffset,
            top: 0,
            bottom: 0,
            child: Center(
              child: SizedBox(
                width: _giftImageSize,
                height: _giftImageSize,
                child: _GiftBoxImage(
                  imageSize: _giftImageSize,
                  visualScale: _imageVisualScale,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  const _HeroText({required this.childName});

  final String childName;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.childHomeGreeting(childName),
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
                height: 1.3,
              ),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.tagline,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
            fontSize: 14,
            height: 1.55,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.heroSubtitle,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 13,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

class _GiftBoxImage extends StatelessWidget {
  const _GiftBoxImage({
    required this.imageSize,
    required this.visualScale,
  });

  final double imageSize;
  final double visualScale;

  @override
  Widget build(BuildContext context) {
    final glowSize = imageSize * 0.78 * visualScale;

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Container(
          width: glowSize,
          height: glowSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                AppColors.neonPurple.withValues(alpha: 0.45),
                AppColors.neonPurple.withValues(alpha: 0.12),
                Colors.transparent,
              ],
              stops: const [0.0, 0.55, 1.0],
            ),
          ),
        ),
        Transform.scale(
          scale: visualScale,
          child: Image.asset(
            'assets/images/gift_box_hero.png',
            width: imageSize,
            height: imageSize,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}
