import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';

class YallaBottomNavItem {
  final String label;
  final String icon;

  const YallaBottomNavItem({required this.label, required this.icon});
}

class YallaBottomNavBar extends StatelessWidget {
  final List<YallaBottomNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const YallaBottomNavBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
    child: NavigationBar(
      destinations: items
          .map(
            (item) => NavigationDestination(
              icon: SvgAsset(
                asset: item.icon,
                height: 24,
                color: AppColors.textSecondary,
              ),
              selectedIcon: SvgAsset(
                asset: item.icon,
                height: 24,
                color: AppColors.primary,
              ),
              label: item.label,
              tooltip: item.label,
            ),
          )
          .toList(),
      selectedIndex: selectedIndex,
      onDestinationSelected: onSelected,
      backgroundColor: AppColors.surface,
      elevation: 0,
      height: 70,
      labelTextStyle: WidgetStateProperty.fromMap({
        WidgetState.selected: AppStyles.semiBold12.copyWith(
          color: AppColors.primary,
        ),
        WidgetState.any: AppStyles.regular12.copyWith(
          color: AppColors.textSecondary,
        ),
      }),
      indicatorColor: AppColors.primary.withValues(alpha: .22),
    ),
  );
}
