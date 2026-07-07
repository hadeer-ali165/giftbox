import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/widgets/dashboard/lamp_widget.dart';

abstract final class RewardStationAssets {
  static const String stand = 'assets/images/reward_stand.png';
  static const String standBackground = 'assets/images/stand_background.png';
  static const String giftBox = 'assets/images/gift_box.png';
}

/// Reward station anchored on the stand photo — elements sit on it, not floating.
class HomeRewardStation extends StatelessWidget {
  const HomeRewardStation({
    super.key,
    required this.childName,
    required this.isLampOn,
    this.onGiftBoxTap,
  });

  final String childName;
  final bool isLampOn;
  final VoidCallback? onGiftBoxTap;

  static const _standAspect = 0.68;
  static const _lampHeight = 158.0;
  static const _lampStandOverlap = 16.0;
  static const _giftBoxWidth = 172.0;
  static const _giftBoxHeight = 152.0;
  static const _backgroundBottomInset = 20.0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final standWidth = (screenWidth - 56).clamp(250.0, 320.0);
    final standHeight = standWidth / _standAspect;
    // Full lamp height above stand top — avoids clipping the shade.
    final totalHeight = standHeight + _lampHeight - _lampStandOverlap + 20;

    return SizedBox(
      width: screenWidth,
      height: totalHeight,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: _backgroundBottomInset,
            child: Image.asset(
              RewardStationAssets.standBackground,
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: _backgroundBottomInset,
            child: const ColoredBox(color: AppColors.background),
          ),
          SizedBox(
            width: standWidth,
            height: totalHeight,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.bottomCenter,
              children: [
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: standHeight,
                  child: Image.asset(
                    RewardStationAssets.stand,
                    width: standWidth,
                    fit: BoxFit.fitWidth,
                    alignment: Alignment.bottomCenter,
                  ),
                ),
                Positioned(
                  bottom: standHeight * 0.585 - 120,
                  left: 0,
                  right: 10,
                  child: Center(
                    child: _GiftBoxOnStand(
                      isActive: isLampOn,
                      onTap: isLampOn ? onGiftBoxTap : null,
                    ),
                  ),
                ),
                Positioned(
                  bottom: standHeight - _lampStandOverlap + 2,
                  child: SizedBox(
                    width: standWidth * 0.55,
                    child: LampImage(isLit: isLampOn, height: _lampHeight),
                  ),
                ),
                Positioned(
                  bottom: standHeight * 0.715 + 35,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: _RewardMessageSign(
                      childName: childName,
                      width: standWidth - 70,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RewardMessageSign extends StatelessWidget {
  const _RewardMessageSign({
    required this.childName,
    required this.width,
  });

  final String childName;
  final double width;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const bodyStyle = TextStyle(
      fontSize: 11,
      height: 1.52,
      color: Color(0xFF3D3D4A),
    );
    const accentStyle = TextStyle(
      fontSize: 11,
      height: 1.52,
      color: Color(0xFFE0458A),
      fontWeight: FontWeight.w700,
    );

    return Container(
      width: width,
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 9),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4FA),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: const Color(0xFFD0D0DC)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            childName,
            style: const TextStyle(
              color: Color(0xFFE0458A),
              fontWeight: FontWeight.w800,
              fontSize: 14,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: bodyStyle,
              children: [
                TextSpan(text: l10n.rewardWhenYouSee),
                TextSpan(text: l10n.rewardLampOn, style: accentStyle),
                TextSpan(text: l10n.rewardWaiting),
                TextSpan(text: l10n.rewardOpenGift),
                TextSpan(text: l10n.rewardSmallGift, style: accentStyle),
                TextSpan(text: l10n.rewardThen),
                TextSpan(text: l10n.rewardTurnOff, style: accentStyle),
                TextSpan(text: l10n.rewardEnd),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GiftBoxOnStand extends StatelessWidget {
  const _GiftBoxOnStand({
    required this.isActive,
    this.onTap,
  });

  final bool isActive;
  final VoidCallback? onTap;

  static const _width = HomeRewardStation._giftBoxWidth;
  static const _height = HomeRewardStation._giftBoxHeight;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 350),
        opacity: isActive ? 1 : 0.42,
        child: AnimatedScale(
          duration: const Duration(milliseconds: 350),
          scale: isActive ? 1 : 0.94,
          child: SizedBox(
            width: _width,
            height: _height,
            child: Image.asset(
              RewardStationAssets.giftBox,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
