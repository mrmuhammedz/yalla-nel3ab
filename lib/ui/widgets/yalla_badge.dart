import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';

class YallaBadge extends StatelessWidget {
  final String text;
  final Color bgColor;

  const YallaBadge({super.key, required this.text, required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Text(
        text,
        style: AppStyles.bold12.copyWith(color: AppColors.onPrimary),
      ),
    );
  }
}
