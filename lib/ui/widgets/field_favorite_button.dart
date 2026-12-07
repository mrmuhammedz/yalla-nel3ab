import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';

class FieldFavoriteButton extends StatelessWidget {
  const FieldFavoriteButton({
    super.key,
    required this.isFavorite,
    required this.onTap,
  });

  final bool isFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.surface,
    shape: const CircleBorder(side: BorderSide(color: AppColors.outline)),
    child: InkWell(
      customBorder: const CircleBorder(),
      onTap: onTap,
      child: SizedBox(
        width: 40,
        height: 40,
        child: Center(
          child: SvgAsset(
            asset: isFavorite ? AppIcons.filledHeart : AppIcons.heart,
            height: 24,
            color: AppColors.primary,
          ),
        ),
      ),
    ),
  );
}
