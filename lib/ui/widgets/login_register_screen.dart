import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/ui/screens/auth/sign_up/sign_up_screen.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_routes.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_badge.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_button.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_header.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_scaffold.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_sec_button.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_text_field.dart';

class LoginRegisterScreen extends StatelessWidget {
  final AuthMode mode;
  final Role role;
  final Function onTap;
  final Map<String, TextEditingController> controllers;

  // final Map<String, String> errorMessages;
  // final GlobalKey<FormState> formKey;

  const LoginRegisterScreen({
    super.key,
    required this.mode,
    required this.onTap,
    required this.controllers,
    this.role = Role.player,
    // required this.errorMessages,
    // this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    final isRegister = mode == AuthMode.register;
    final buttonText = isRegister ? 'Sign up' : 'Log in';

    return YallaScaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            SizedBox(height: 16),
            if (isRegister)
              YallaHeader(
                leading: YallaSecButton(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: SvgAsset(asset: AppIcons.arrowLeft),
                ),
              ),
            SizedBox(height: isRegister ? 24 : 56),
            Text(
              isRegister ? 'Create your account' : 'Login to your account',
              style: AppStyles.semiBold24.copyWith(color: AppColors.textPrimary),
            ),
            SizedBox(height: 24),
            if (isRegister) ...[
              YallaBadge(text: role.name == 'player' ? 'Player' : 'Field Owner', bgColor: AppColors.primary),
              SizedBox(height: 16),
              nameField(),
              SizedBox(height: 16),
            ],
            emailField(),
            SizedBox(height: 16),
            if (isRegister) ...[phoneField(), SizedBox(height: 16)],
            passwordField(isRegister),
            if (isRegister) ...[
              SizedBox(height: 16),
              confirmPasswordField(),
              SizedBox(height: 4),
            ],
            if (!isRegister) ...[
              SizedBox(height: 8),
              forgetPasswordButton(context),
            ],
            SizedBox(height: 47),
            loginRegisterButton(buttonText),
            // if (errorMessages["default"]!.isNotEmpty) ...[
            //   SizedBox(height: 8),
            //   Text(
            //     errorMessages["default"]!,
            //     textAlign: TextAlign.center,
            //     style: AppStyles.regular14.copyWith(
            //       color: AppColors.error,
            //     ),
            //   ),
            //   SizedBox(height: 8),
            // ],
            SizedBox(height: 32),
            loginRegisterSwitchButton(context, isRegister),
            SizedBox(height: 32),
            dividerRow(),
            SizedBox(height: 24),
            loginRegisterWithGoogleButton(),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Row dividerRow() {
    return Row(
      children: [
        Expanded(child: Divider(thickness: 1, color: AppColors.outline)),
        SizedBox(width: 16),
        Text(
          'Or',
          style: AppStyles.medium16.copyWith(color: AppColors.primary),
        ),
        SizedBox(width: 16),
        Expanded(child: Divider(thickness: 1, color: AppColors.outline)),
      ],
    );
  }

  Widget loginRegisterWithGoogleButton() {
    // AbsorbPointer(
    // absorbing: _isBusy,
    // child: Opacity(
    //   opacity: widget.isLoginOrRegisterLoading ? 0.6 : 1,
    //   child:
    return YallaButton(
      bgColor: AppColors.surface,
      onPressed: () {},
      icon: AppImages.google,
      text: Text(
        'Continue with Google',
        style: AppStyles.medium18.copyWith(color: AppColors.primary),
      ),
    );
    //     ),
    //   ),
    // );
  }

  Row loginRegisterSwitchButton(BuildContext context, bool isRegister) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          isRegister ? 'Already have an account? ' : 'Don’t have an account? ',
          style: AppStyles.regular14.copyWith(color: AppColors.textSecondary),
        ),
        GestureDetector(
          onTap: () {
            isRegister
                ? Navigator.popUntil(context, (route) => route.isFirst)
                : Navigator.push(context, AppRoutes.register(Role.owner));
          },
          child: Text(
            isRegister ? 'Login' : 'Sign Up',
            style: AppStyles.semiBold14.copyWith(
              decoration: .underline,
              color: AppColors.primary,
              decorationColor: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }

  Widget loginRegisterButton(String buttonText) {
    // AbsorbPointer(
    // absorbing: _isBusy,
    // child: Opacity(
    //   opacity: _isGoogleLoading ? 0.6 : 1,
    //   child:
    return YallaButton(
      onPressed: () {},
      text: Text(
        buttonText,
        style: AppStyles.medium20.copyWith(color: AppColors.onPrimary),
      ),
    );
    //     ),
    //   ),
    // );
  }

  Align forgetPasswordButton(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.centerEnd,
      child: GestureDetector(
        onTap: () {
          Navigator.push(context, AppRoutes.forgetPassword());
        },
        child: Text(
          'Forget Password?',
          style: AppStyles.semiBold14.copyWith(
            decoration: .underline,
            color: AppColors.primary,
            decorationColor: AppColors.primary,
          ),
        ),
      ),
    );
  }

  YallaTextField confirmPasswordField() {
    return YallaTextField(
      label: 'Confirm your password',
      prefixIcon: AppIcons.lock,
      suffixIcon: AppIcons.eye,
      suffixIconInactive: AppIcons.eyeSlash,
      controller: controllers["confirmPassword"],
      obscureText: true,
      textInputAction: TextInputAction.done,
      // validator: (value) {
      //   if (value == null || value.trim().isEmpty) {
      //     return _appLocalizations.pleaseEnterYourPassword;
      //   }
      //   if (value != widget.controllers["password"]!.text) {
      //     return _appLocalizations.passwordsDontMatch;
      //   }
      //   return null;
      // },
    );
  }

  YallaTextField passwordField(bool isRegister) {
    return YallaTextField(
      label: 'Enter your password',
      prefixIcon: AppIcons.lock,
      suffixIcon: AppIcons.eye,
      suffixIconInactive: AppIcons.eyeSlash,
      obscureText: true,
      textInputAction: isRegister ? TextInputAction.next : TextInputAction.done,
      controller: controllers["password"],
      // validator: (value) {
      //   if (value == null || value.trim().isEmpty) {
      //     return _appLocalizations.pleaseEnterYourPassword;
      //   }
      //   if (value.length < 6) {
      //     return _appLocalizations.passwordMustBeAtLeast6Characters;
      //   }
      //   if (!RegExp(r'[A-Z]').hasMatch(value)) {
      //     return _appLocalizations.passwordMustContainUppercase;
      //   }
      //   if (!RegExp(r'[a-z]').hasMatch(value)) {
      //     return _appLocalizations.passwordMustContainLowercase;
      //   }
      //   if (!RegExp(r'[0-9]').hasMatch(value)) {
      //     return _appLocalizations.passwordMustContainNumber;
      //   }
      //   return null;
      // },
    );
  }

  YallaTextField emailField() {
    return YallaTextField(
      label: 'Enter your email',
      prefixIcon: AppIcons.mail,
      controller: controllers["email"],
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      // validator: (value) {
      //   if (widget.errorMessages["email"] != null &&
      //       widget.errorMessages["email"]!.isNotEmpty) {
      //     final error = widget.errorMessages["email"];
      //     widget.errorMessages["email"] = "";
      //     return error;
      //   }
      //   if (value == null || value.trim().isEmpty) {
      //     return _appLocalizations.pleaseEnterYourEmail;
      //   }
      //   if (!value.contains("@")) {
      //     return _appLocalizations.pleaseEnterValidEmail;
      //   }
      //   return null;
      // },
    );
  }

  YallaTextField phoneField() {
    return YallaTextField(
      label: 'Enter your phone',
      prefixIcon: AppIcons.phone,
      controller: controllers["phone"],
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.next,
      // validator: (value) {
      //   if (widget.errorMessages["email"] != null &&
      //       widget.errorMessages["email"]!.isNotEmpty) {
      //     final error = widget.errorMessages["email"];
      //     widget.errorMessages["email"] = "";
      //     return error;
      //   }
      //   if (value == null || value.trim().isEmpty) {
      //     return _appLocalizations.pleaseEnterYourEmail;
      //   }
      //   if (!value.contains("@")) {
      //     return _appLocalizations.pleaseEnterValidEmail;
      //   }
      //   return null;
      // },
    );
  }

  YallaTextField nameField() {
    return YallaTextField(
      label: 'Enter your name',
      prefixIcon: AppIcons.user,
      controller: controllers["name"],
      textInputAction: TextInputAction.next,
      // validator: (value) {
      //   if (value == null || value.trim().isEmpty) {
      //     return _appLocalizations.pleaseEnterYourName;
      //   }
      //   if (value.trim().length < 2) {
      //     return _appLocalizations.nameMustBeAtLeast2Characters;
      //   }
      //   return null;
      // },
    );
  }
}

enum AuthMode { login, register }
