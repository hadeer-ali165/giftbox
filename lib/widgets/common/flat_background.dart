import 'package:flutter/material.dart';
import 'package:gift_box/core/theme/app_colors.dart';

/// Flat, seamless screen background — no split gradients.
class FlatBackground extends StatelessWidget {
  const FlatBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: child,
    );
  }
}
