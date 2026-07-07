import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/widgets/common/glass_card.dart';

/// Asset paths for the real lamp photos (off / on).
abstract final class LampAssets {
  static const String off = 'assets/images/lamp_off.png';
  static const String on = 'assets/images/lamp_on.png';
}

/// Interactive lamp that reflects progress toward a points goal.
class LampWidget extends StatelessWidget {
  const LampWidget({
    super.key,
    required this.currentPoints,
    required this.targetPoints,
    required this.isPoweredOn,
    this.onTogglePower,
  });

  final int currentPoints;
  final int targetPoints;
  final bool isPoweredOn;
  final VoidCallback? onTogglePower;

  bool get isReady => currentPoints >= targetPoints;

  double get progress =>
      targetPoints == 0 ? 0 : (currentPoints / targetPoints).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      borderColor: isPoweredOn
          ? AppColors.lampGlow.withValues(alpha: 0.5)
          : AppColors.neonPurple.withValues(alpha: 0.25),
      child: Column(
        children: [
          Text(
            l10n.lampTitle,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 6),
          Text(
            isPoweredOn
                ? l10n.lampLit
                : isReady
                    ? l10n.lampReadyToTurnOn
                    : l10n.lampCompleteTasks,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMuted,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          LampImage(isLit: isPoweredOn, height: 260),
          if (onTogglePower != null) ...[
            const SizedBox(height: 20),
            _LampPowerButton(
              isPoweredOn: isPoweredOn,
              onPressed: onTogglePower!,
            ),
          ],
          const SizedBox(height: 20),
          _ProgressCounter(
            current: currentPoints,
            target: targetPoints,
            isReady: isReady,
            isPoweredOn: isPoweredOn,
          ),
        ],
      ),
    );
  }
}

/// Lamp photo with optional glow — shared across home and lamp screens.
class LampImage extends StatelessWidget {
  const LampImage({
    super.key,
    required this.isLit,
    this.height = 200,
  });

  final bool isLit;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (isLit) ...[
            Container(
              width: height * 0.7,
              height: height * 0.7,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.lampGlow.withValues(alpha: 0.35),
                    blurRadius: height * 0.18,
                    spreadRadius: height * 0.03,
                  ),
                ],
              ),
            ),
          ],
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 600),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.96, end: 1).animate(animation),
                  child: child,
                ),
              );
            },
            child: Transform.flip(
              flipX: isLit,
              child: Image.asset(
                isLit ? LampAssets.on : LampAssets.off,
                key: ValueKey(isLit),
                height: height,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LampPowerButton extends StatelessWidget {
  const _LampPowerButton({
    required this.isPoweredOn,
    required this.onPressed,
  });

  final bool isPoweredOn;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final color = isPoweredOn ? AppColors.lampGlow : AppColors.neonPurple;

    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(
          isPoweredOn ? Icons.lightbulb_rounded : Icons.lightbulb_outline_rounded,
          size: 22,
        ),
        label: Text(isPoweredOn ? l10n.turnOffLamp : l10n.turnOnLamp),
        style: ElevatedButton.styleFrom(
          backgroundColor: color.withValues(alpha: isPoweredOn ? 0.22 : 0.35),
          foregroundColor: isPoweredOn ? AppColors.lampGlow : AppColors.textPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: color.withValues(alpha: 0.55)),
          ),
        ),
      ),
    );
  }
}

class _ProgressCounter extends StatelessWidget {
  const _ProgressCounter({
    required this.current,
    required this.target,
    required this.isReady,
    required this.isPoweredOn,
  });

  final int current;
  final int target;
  final bool isReady;
  final bool isPoweredOn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final remaining = (target - current).clamp(0, target);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$current',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: isPoweredOn
                        ? AppColors.lampGlow
                        : isReady
                            ? AppColors.success
                            : AppColors.neonCyan,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Text(
              l10n.pointsSlash(target),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.textMuted,
                  ),
            ),
            const SizedBox(width: 6),
            Text(
              l10n.pointUnit,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: target == 0 ? 0 : (current / target).clamp(0.0, 1.0),
            minHeight: 8,
            backgroundColor: AppColors.lampOff,
            color: isPoweredOn
                ? AppColors.lampGlow
                : isReady
                    ? AppColors.success
                    : AppColors.neonPurple,
          ),
        ),
        if (!isReady && remaining > 0) ...[
          const SizedBox(height: 8),
          Text(
            l10n.pointsRemainingLamp(remaining),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.neonPurple,
                  fontSize: 13,
                ),
          ),
        ],
      ],
    );
  }
}
