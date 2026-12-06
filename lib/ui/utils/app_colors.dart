import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  // dark theme
  static const background = Color(0xFF0B0F0C);
  static const surface = Color(0xFF141A15);
  static const elevated = Color(0xFF1D251E);
  static const primary = Color(0xFFD5FF38);
  static const onPrimary = background;
  static const accentText = primary;
  static const textPrimary = Color(0xFFF2F5EF);
  static const textSecondary = Color(0xFF8A968C);
  static const outline = Color(0xFF2A352C);
  static const success = Color(0xFF3DDC84);
  static const warning = Color(0xFFFFB020);
  static const error = Color(0xFFFF5C5C);

  // light theme
  static const backgroundLight = Color(0xFFF6F8F2);
  static const surfaceLight = Color(0xFFFFFFFF);
  static const elevatedLight = Color(0xFFECF0E6);
  static const accentTextLight = Color(0xFF3E6B00);
  static const textPrimaryLight = background;
  static const textSecondaryLight = Color(0xFF5F6B61);
  static const outlineLight = Color(0xFFDDE3D6);
  static const successLight = Color(0xFF1E9E57);
  static const warningLight = Color(0xFFC77700);
  static const errorLight = Color(0xFFD23B3B);
}
