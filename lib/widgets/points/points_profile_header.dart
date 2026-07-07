import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/widgets/common/child_avatar.dart';

class PointsProfileHeader extends StatelessWidget {
  const PointsProfileHeader({
    super.key,
    required this.childName,
    required this.currentPoints,
    this.avatarPath,
  });

  final String childName;
  final int currentPoints;
  final String? avatarPath;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Column(
        children: [
          ChildAvatar(
            name: childName,
            avatarPath: avatarPath,
            size: 88,
            borderColor: AppColors.neonPurple.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 12),
          Text(
            childName,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: Text(
              context.l10n.homePointsLabel(currentPoints),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.neonCyan,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
