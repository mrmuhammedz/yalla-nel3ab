import 'package:material_ui/material_ui.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';

class YallaButton extends StatelessWidget {
  final Widget text;
  final VoidCallback onPressed;
  final String? icon;
  final Color bgColor;

  const YallaButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.bgColor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        fixedSize: Size(double.infinity, 48),
        side: BorderSide(
          color: icon == null
              ? Colors.transparent
              : AppColors.outline,
        ),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Image.asset(icon!),
            SizedBox(width: 16),
          ],
          text,
        ],
      ),
    );
  }
}
