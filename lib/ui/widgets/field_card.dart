import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/models/field_dm.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/field_pitch_image.dart';
import 'package:yalla_nel3ab/ui/widgets/field_favorite_button.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_badge.dart';

class FieldCard extends StatelessWidget {
  final FieldDm field;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onTap;
  final String heroSourceScreen;

  const FieldCard({
    super.key,
    required this.field,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.heroSourceScreen,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      height: 320,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.outline),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Hero(
                    tag: fieldHeroTag(field, heroSourceScreen),
                    child: FieldPitchImage(field: field, borderRadius: 8),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: FieldFavoriteButton(
                    isFavorite: isFavorite,
                    onTap: onFavoriteTap,
                  ),
                ),
                Positioned(
                  bottom: 8,
                  left: 8,
                  child: YallaBadge(
                    text: 'Available Today',
                    bgColor: AppColors.success,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(right: 4, left: 4, bottom: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  field.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.bold16.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${field.sport} • ${field.area}',
                  style: AppStyles.regular13.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '★ 4.8',
                      style: AppStyles.bold13.copyWith(
                        color: AppColors.warning,
                      ),
                    ),
                    Text(
                      'EGP ${field.price}/hr',
                      style: AppStyles.bold14.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
