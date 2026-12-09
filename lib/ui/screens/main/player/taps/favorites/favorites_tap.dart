import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/models/field_dm.dart';
import 'package:yalla_nel3ab/ui/screens/main/player/taps/home/field_details_screen.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/field_card.dart';

class FavoritesTap extends StatelessWidget {
  final List<FieldDm> fields;
  final ValueChanged<FieldDm> onFavoriteTap;

  const FavoritesTap({
    super.key,
    required this.fields,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        Text(
          'Favorites',
          style: AppStyles.bold26.copyWith(color: AppColors.textPrimary),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.only(bottom: 16),
            itemCount: fields.length,
            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final field = fields[index];
              return FieldCard(
                field: field,
                heroSourceScreen: 'Player / Favorites',
                isFavorite: true,
                onFavoriteTap: () => onFavoriteTap(field),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => FieldDetailsScreen(
                      field: field,
                      heroSourceScreen: 'Player / Favorites',
                      isFavorite: true,
                      onFavoriteTap: () => onFavoriteTap(field),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
}
