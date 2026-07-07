import 'package:flutter/material.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/models/child_account.dart';
import 'package:gift_box/widgets/common/child_avatar.dart';

class ParentChildSelector extends StatelessWidget {
  const ParentChildSelector({
    super.key,
    required this.children,
    required this.activeChildId,
    required this.onSelected,
  });

  final List<ChildAccount> children;
  final int? activeChildId;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    if (children.length <= 1) return const SizedBox.shrink();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: children.map((child) {
          final isActive = child.id == activeChildId;
          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: ChoiceChip(
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ChildAvatar(
                    name: child.name,
                    avatarPath: child.displayAvatar,
                    size: 24,
                    iconSize: 12,
                  ),
                  const SizedBox(width: 6),
                  Text(child.name),
                ],
              ),
              selected: isActive,
              onSelected: (_) => onSelected(child.id),
              selectedColor: AppColors.neonPurple.withValues(alpha: 0.35),
              backgroundColor: AppColors.surface,
              side: BorderSide(
                color: isActive
                    ? AppColors.neonPurple
                    : AppColors.glassBorder,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
