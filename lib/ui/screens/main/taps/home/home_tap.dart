import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/models/sport_dm.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/screens/main/taps/home/field_details_screen.dart';
import 'package:yalla_nel3ab/ui/widgets/field_card.dart';
import 'package:yalla_nel3ab/ui/widgets/filters_bottom_sheet.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_tap_bar.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_text_field.dart';

import '../../../../../models/field_dm.dart';

class HomeTap extends StatefulWidget {
  final String? userName;

  const HomeTap({super.key, this.userName});

  @override
  State<HomeTap> createState() => _HomeTapState();
}

class _HomeTapState extends State<HomeTap> {
  static const _sports = [
    SportDm(id: Sports.all, name: 'All', icon: AppIcons.grid),
    SportDm(id: Sports.football, name: 'Football', icon: AppIcons.football),
    SportDm(id: Sports.padel, name: 'Padel', icon: AppIcons.padel),
    SportDm(
      id: Sports.basketball,
      name: 'Basketball',
      icon: AppIcons.basketball,
    ),
    SportDm(
      id: Sports.volleyball,
      name: 'Volleyball',
      icon: AppIcons.volleyball,
    ),
    SportDm(id: Sports.tennis, name: 'Tennis', icon: AppIcons.tennis),
    SportDm(id: Sports.squash, name: 'Squash', icon: AppIcons.squash),
    SportDm(id: Sports.handball, name: 'Handball', icon: AppIcons.handball),
  ];
  static const _fields = [
    FieldDm(
      name: 'Camp Nou Mini Pitch',
      sport: 'Football',
      area: 'Maadi',
      price: 'EGP 350/hr',
      kind: Sports.football,
    ),
    FieldDm(
      name: 'Smash Padel Club',
      sport: 'Padel',
      area: 'Zamalek',
      price: 'EGP 280/hr',
      kind: Sports.padel,
    ),
  ];

  int _selectedSport = 0;
  String _search = '';
  final Set<String> _favoriteFields = {};

  @override
  Widget build(BuildContext context) {
    final filteredFields = _fields.where((field) {
      final matchesSport =
          _selectedSport == 0 || field.sport == _sports[_selectedSport].name;
      final query = _search.trim().toLowerCase();
      final matchesSearch =
          query.isEmpty ||
          '${field.name} ${field.area} ${field.sport}'.toLowerCase().contains(
            query,
          );
      return matchesSport && matchesSearch;
    }).toList();

    return Column(
      children: [
        const SizedBox(height: 16),
        _header(),
        const SizedBox(height: 16),
        _searchBar(), //
        const SizedBox(height: 16),
        YallaTapBar(
          sports: _sports,
          onTap: (index) => setState(() => _selectedSport = index),
        ),
        const SizedBox(height: 16),
        _sectionHeader(),
        const SizedBox(height: 16),
        buildListView(filteredFields),
      ],
    );
  }

  Expanded buildListView(List<FieldDm> filteredFields) {
    return Expanded(
      child: ListView.separated(
        padding: const EdgeInsets.only(bottom: 16),
        itemCount: filteredFields.length,
        separatorBuilder: (_, _) => const SizedBox(height: 16),
        itemBuilder: (_, index) {
          final field = filteredFields[index];
          return FieldCard(
            field: field,
            isFavorite: _favoriteFields.contains(field.name),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => FieldDetailsScreen(
                  field: field,
                  isFavorite: _favoriteFields.contains(field.name),
                  onFavoriteTap: () => setState(() {
                    if (!_favoriteFields.add(field.name)) {
                      _favoriteFields.remove(field.name);
                    }
                  }),
                ),
              ),
            ),
            onFavoriteTap: () => setState(() {
              if (!_favoriteFields.add(field.name)) {
                _favoriteFields.remove(field.name);
              }
            }),
          );
        },
      ),
    );
  }

  Widget _header() {
    final name = (widget.userName ?? '').trim();
    final firstName = name.isEmpty ? 'Guest' : name.split(RegExp(r'\s+')).first;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Hello, $firstName',
              style: AppStyles.regular14.copyWith(color: AppColors.textPrimary),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  'Cairo, Maadi',
                  style: AppStyles.bold20.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.keyboard_arrow_down,
                  size: 18,
                  color: AppColors.textPrimary,
                ),
              ],
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.outline),
          ),
          child: GestureDetector(
            onTap: () {},
            child: SvgAsset(asset: AppIcons.notification),
          ),
        ),
      ],
    );
  }

  Widget _searchBar() => YallaTextField(
    hintText: 'Search fields, areas...',
    prefixIcon: AppIcons.search,
    textInputAction: TextInputAction.search,
    onChanged: (value) => setState(() => _search = value),
    suffixIconWidget: Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: const SvgAsset(
          asset: AppIcons.filter,
          height: 18,
          color: AppColors.background,
        ),
      ),
    ),
    onSuffixIconWidgetTap: () {
      FocusManager.instance.primaryFocus?.unfocus();
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: false,
        backgroundColor: Colors.transparent,
        barrierColor: Colors.black.withValues(alpha: .6),
        builder: (_) => const FiltersBottomSheet(),
      );
    },
  );

  Widget _sectionHeader() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        'Available fields',
        style: AppStyles.bold18.copyWith(color: AppColors.textPrimary),
      ),
      GestureDetector(
        onTap: () {},
        child: Text(
          'See all',
          style: AppStyles.bold13.copyWith(color: AppColors.primary),
        ),
      ),
    ],
  );
}
