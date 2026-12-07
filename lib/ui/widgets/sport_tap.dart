import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/models/sport_dm.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';

class SportTap extends StatelessWidget {
  final SportDm sport;
  final bool selected;
  final VoidCallback onTap;

  const SportTap({
    super.key,
    required this.sport,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : AppColors.surface,
        border: Border.all(
          color: selected ? AppColors.primary : AppColors.outline,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          SvgAsset(
            asset: sport.icon,
            color: selected ? AppColors.background : AppColors.primary,
          ),
          const SizedBox(width: 8),
          Text(
            sport.name,
            style: AppStyles.medium16.copyWith(
              color: selected ? AppColors.background : AppColors.textPrimary,
            ),
          ),
        ],
      ),
    ),
  );
}
