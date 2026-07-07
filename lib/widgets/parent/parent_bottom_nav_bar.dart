import 'package:flutter/material.dart';
import 'package:gift_box/core/l10n_extension.dart';
import 'package:gift_box/core/theme/app_colors.dart';

class ParentBottomNavBar extends StatelessWidget {
  const ParentBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.pendingCount,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final int pendingCount;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final items = [
      _NavItem(icon: Icons.home_rounded, label: l10n.navHome),
      _NavItem(icon: Icons.storefront_rounded, label: l10n.navStore),
      _NavItem(icon: Icons.task_alt_rounded, label: l10n.navApprovals),
      _NavItem(icon: Icons.checklist_rounded, label: l10n.navTasks),
      _NavItem(icon: Icons.family_restroom_rounded, label: l10n.navFamily),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.backgroundElevated,
        border: Border(top: BorderSide(color: AppColors.glassBorder)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            children: List.generate(items.length, (index) {
              final item = items[index];
              return Expanded(
                child: _NavBarItem(
                  icon: item.icon,
                  label: item.label,
                  isSelected: currentIndex == index,
                  badge: index == 2 && pendingCount > 0 ? pendingCount : null,
                  onTap: () => onTap(index),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

class _NavBarItem extends StatelessWidget {
  const _NavBarItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.badge,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final int? badge;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.neonPurple : AppColors.textMuted;

    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: isSelected
                    ? BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: AppColors.neonPurple.withValues(alpha: 0.25),
                        border: Border.all(
                          color: AppColors.neonPurple.withValues(alpha: 0.5),
                        ),
                      )
                    : null,
                alignment: Alignment.center,
                child: Icon(icon, color: color, size: 22),
              ),
              if (badge != null)
                Positioned(
                  top: -2,
                  right: -2,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.neonPink,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$badge',
                      style: const TextStyle(fontSize: 9, color: Colors.white),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: color,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
