import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

/// Bottom tab bar for the top-level screens — see
/// syncroom_master_prompt.md Section 17. Each tab navigates independently
/// (no persistent shell), so [currentIndex] just reflects whichever of
/// those screens is hosting this bar.
class SyncRoomBottomNav extends StatelessWidget {
  const SyncRoomBottomNav({super.key, required this.currentIndex});

  final int currentIndex;

  static const _items = [
    (icon: LucideIcons.home, label: 'Home', route: '/home'),
    (icon: LucideIcons.search, label: 'Search', route: '/search'),
    (icon: LucideIcons.plusCircle, label: 'Room', route: '/create-room'),
    (icon: LucideIcons.users, label: 'Friends', route: '/friends'),
    (icon: LucideIcons.user, label: 'Profile', route: '/profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
          child: Row(
            children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(
                  child: _NavTab(
                    icon: _items[i].icon,
                    label: _items[i].label,
                    isSelected: i == currentIndex,
                    onTap: () => context.go(_items[i].route),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavTab extends StatelessWidget {
  const _NavTab({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.brandLight : AppColors.textSecondary;
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.label.copyWith(color: color)),
        ],
      ),
    );
  }
}
