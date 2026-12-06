import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';

class YallaSecButton extends StatelessWidget {
  final double horizontalPadding;
  final double verticalPadding;
  final double radius;
  final VoidCallback? onTap;
  final Widget child;
  final Color bgColor;

  const YallaSecButton({
    super.key,
    this.horizontalPadding = 4,
    this.verticalPadding = 4,
    this.radius = 8,
    this.bgColor = AppColors.surface,
    this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(radius),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: AppColors.outline),
          color: bgColor,
        ),
        child: child,
      ),
    );
  }
}
