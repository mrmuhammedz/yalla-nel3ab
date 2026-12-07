import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yalla_nel3ab/providers/user_provider.dart';
import 'package:yalla_nel3ab/ui/screens/main/taps/home/home_tap.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_scaffold.dart';

class PlayerMainScreen extends StatefulWidget {
  const PlayerMainScreen({super.key});

  @override
  State<PlayerMainScreen> createState() => _PlayerMainScreenState();
}

class _PlayerMainScreenState extends State<PlayerMainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    final tabs = [
      HomeTap(userName: user?.name),
      const Center(
        child: Column(
          children: [
            Text('Bookings'),
            SvgAsset(asset: AppIcons.calendar),
          ],
        ),
      ),
      const Center(
        child: Column(
          children: [
            Text('Favorites'),
            SvgAsset(asset: AppIcons.heart),
          ],
        ),
      ),
      const Center(
        child: Column(
          children: [
            Text('Profile'),
            SvgAsset(asset: AppIcons.user),
          ],
        ),
      ),
    ];

    return YallaScaffold(
      body: IndexedStack(index: _selectedIndex, children: tabs),
      bottomNavigationBar: playerBottomNavigationBar(
        onSelected: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }

  Widget playerBottomNavigationBar({required ValueChanged<int> onSelected}) {
    const items = [
      (label: 'Home', icon: AppIcons.home),
      (label: 'Bookings', icon: AppIcons.calendar),
      (label: 'Favorites', icon: AppIcons.heart),
      (label: 'Profile', icon: AppIcons.user),
    ];

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: NavigationBar(
        destinations: List.generate(items.length, (index) {
          final item = items[index];
          final selected = index == _selectedIndex;
          return NavigationDestination(
            icon: SvgAsset(
              asset: item.icon,
              height: 24,
              color: selected ? AppColors.primary : AppColors.textSecondary,
            ),
            label: item.label,
            tooltip: item.label,
          );
        }),
        selectedIndex: _selectedIndex,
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
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        indicatorColor: AppColors.primary.withValues(alpha: .22),
      ),
    );
  }
}
