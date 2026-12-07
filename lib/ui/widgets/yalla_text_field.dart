import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';

class YallaTextField extends StatefulWidget {
  final String? label;
  final String? hintText;
  final String? prefixIcon;
  final String? suffixIcon;
  final Widget? suffixIconWidget;
  final VoidCallback? onSuffixIconWidgetTap;
  final String? suffixIconInactive;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;

  const YallaTextField({
    super.key,
    this.label,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.suffixIconInactive,
    this.controller,
    this.validator,
    this.onChanged,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.suffixIconWidget,
    this.onSuffixIconWidgetTap,
  });

  @override
  State<YallaTextField> createState() => _YallaTextFieldState();
}

class _YallaTextFieldState extends State<YallaTextField> {
  late bool _isObscured = widget.obscureText;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColors.outline),
    );

    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      maxLines: widget.obscureText || widget.suffixIconWidget != null ? 1 : null,
      obscureText: _isObscured,
      style: AppStyles.regular14.copyWith(color: AppColors.textPrimary),
      cursorColor: AppColors.primary,
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        border: border,
        disabledBorder: border,
        enabledBorder: border,
        focusedBorder: border,
        focusedErrorBorder: border.copyWith(
          borderSide: BorderSide(width: 1.5, color: AppColors.error),
        ),
        labelText: widget.label,
        labelStyle: AppStyles.regular14.copyWith(
          color: AppColors.textSecondary,
        ),
        hintText: widget.hintText,
        hintStyle: AppStyles.regular14.copyWith(color: AppColors.textSecondary),
        prefixIcon: widget.prefixIcon != null
            ? Padding(
                padding: const EdgeInsets.only(left: 12, right: 8),
                child: SvgAsset(asset: widget.prefixIcon!),
              )
            : null,
        suffixIcon: widget.suffixIcon != null
            ? GestureDetector(
                onTap: () {
                  setState(() {
                    _isObscured = !_isObscured;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 12, left: 8),
                  child: SvgAsset(
                    asset: _isObscured
                        ? widget.suffixIconInactive!
                        : widget.suffixIcon!,
                    color: AppColors.textSecondary,
                  ),
                ),
              )
            : widget.suffixIconWidget == null
            ? null
            : GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: widget.onSuffixIconWidgetTap,
                child: widget.suffixIconWidget,
              ),
        filled: true,
        fillColor: AppColors.surface,
        prefixIconConstraints: BoxConstraints(maxHeight: 24),
        suffixIconConstraints: BoxConstraints(maxHeight: widget.suffixIconWidget == null ? 24 : 32),
      ),
    );
  }
}
