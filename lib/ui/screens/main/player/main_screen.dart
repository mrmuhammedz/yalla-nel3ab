import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yalla_nel3ab/data/mock_fields.dart';
import 'package:yalla_nel3ab/models/field_dm.dart';
import 'package:yalla_nel3ab/providers/user_provider.dart';
import 'package:yalla_nel3ab/ui/screens/main/player/taps/favorites/favorites_tap.dart';
import 'package:yalla_nel3ab/ui/screens/main/player/taps/home/home_tap.dart';
import 'package:yalla_nel3ab/ui/screens/main/shared/profile/profile_tap.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_bottom_nav_bar.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_scaffold.dart';

class PlayerMainScreen extends StatefulWidget {
  const PlayerMainScreen({super.key});

  @override
  State<PlayerMainScreen> createState() => _PlayerMainScreenState();
}

class _PlayerMainScreenState extends State<PlayerMainScreen> {
  int _selectedIndex = 0;
  final Set<String> _favoriteFieldNames = {};

  void _toggleFavorite(FieldDm field) {
    setState(() {
      if (!_favoriteFieldNames.add(field.name)) {
        _favoriteFieldNames.remove(field.name);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    final tabs = [
      HomeTap(
        userName: user?.name,
        favoriteFieldNames: _favoriteFieldNames,
        onFavoriteTap: _toggleFavorite,
      ),
      const Center(child: Text('Bookings')),
      FavoritesTap(
        fields: MockFields.all
            .where((field) => _favoriteFieldNames.contains(field.name))
            .toList(),
        onFavoriteTap: _toggleFavorite,
      ),
      const ProfileTap(),
    ];

    return YallaScaffold(
      body: IndexedStack(index: _selectedIndex, children: tabs),
      bottomNavigationBar: YallaBottomNavBar(
        items: const [
          YallaBottomNavItem(label: 'Home', icon: AppIcons.home),
          YallaBottomNavItem(label: 'Bookings', icon: AppIcons.calendar),
          YallaBottomNavItem(label: 'Favorites', icon: AppIcons.heart),
          YallaBottomNavItem(label: 'Profile', icon: AppIcons.user),
        ],
        selectedIndex: _selectedIndex,
        onSelected: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }
}
