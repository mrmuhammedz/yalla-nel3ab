import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yalla_nel3ab/models/user_dm.dart';
import 'package:yalla_nel3ab/providers/user_provider.dart';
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

enum AuthMode { login, register }

class LoginRegisterScreen extends StatefulWidget {
  final AuthMode mode;
  final Role role;
  final Future<UserDm?> Function() onTap;
  final Future<UserDm?> Function() onGoogleTap;
  final Map<String, TextEditingController> controllers;

  const LoginRegisterScreen({
    super.key,
    required this.mode,
    required this.onTap,
    required this.onGoogleTap,
    required this.controllers,
    this.role = Role.player,
  });

  @override
  State<LoginRegisterScreen> createState() => _LoginRegisterScreenState();
}

class _LoginRegisterScreenState extends State<LoginRegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isSubmitting = false;
  bool _isGoogleLoading = false;
  late final _provider = context.watch<UserProvider>();

  @override
  Widget build(BuildContext context) {
    final isRegister = widget.mode == AuthMode.register;

    return YallaScaffold(
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              if (isRegister)
                YallaHeader(
                  leading: YallaSecButton(
                    onTap: () {
                      context.read<UserProvider>().clearError();
                      Navigator.of(context).maybePop();
                    },
                    child: SvgAsset(asset: AppIcons.arrowLeft),
                  ),
                ),
              SizedBox(height: isRegister ? 24 : 56),
              Text(
                isRegister ? 'Create your account' : 'Login to your account',
                style: AppStyles.semiBold24.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 24),
              if (isRegister) ...[
                YallaBadge(
                  text: widget.role == Role.player ? 'Player' : 'Field Owner',
                  bgColor: AppColors.primary,
                ),
                const SizedBox(height: 16),
                nameField(),
                const SizedBox(height: 16),
              ],
              emailField(),
              const SizedBox(height: 16),
              if (isRegister) ...[phoneField(), const SizedBox(height: 16)],
              passwordField(isRegister),
              if (isRegister) ...[
                const SizedBox(height: 16),
                confirmPasswordField(),
                const SizedBox(height: 4),
              ],
              if (!isRegister) ...[
                const SizedBox(height: 8),
                forgetPasswordButton(context),
              ],
              const SizedBox(height: 32),
              loginRegisterButton(isRegister ? 'Sign up' : 'Log in'),
              if (_provider.errorCode != null) ...[
                const SizedBox(height: 8),
                Text(
                  _errorMessage(_provider.errorCode!),
                  style: AppStyles.regular14.copyWith(color: AppColors.error),
                ),
              ],
              const SizedBox(height: 24),
              loginRegisterSwitchButton(context, isRegister),
              const SizedBox(height: 24),
              dividerRow(),
              const SizedBox(height: 24),
              loginRegisterWithGoogleButton(),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  bool get _isBusy => _isSubmitting || _isGoogleLoading;

  Future<void> _submit({required bool google}) async {
    if (!google && !(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _isSubmitting = !google;
      _isGoogleLoading = google;
      _provider.clearError();
    });
    try {
      final user = await (google ? widget.onGoogleTap() : widget.onTap());
      if (user != null && mounted) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
          _isGoogleLoading = false;
        });
      }
    }
  }

  String _errorMessage(String code) => switch (code) {
    'invalid-credential' ||
    'wrong-password' ||
    'user-not-found' => 'Email or password is incorrect.',
    'email-already-in-use' => 'This email is already registered.',
    'weak-password' => 'Choose a stronger password.',
    'invalid-email' => 'Enter a valid email address.',
    'network-request-failed' => 'Check your internet connection and try again.',
    'google-clientConfigurationError' => 'Google sign-in setup is incomplete. Check Firebase SHA-1 and OAuth settings.',
    'google-canceled' =>
      'Google sign-in was cancelled or its OAuth setup is incomplete.',
    'cancelled' || 'canceled' => 'Google sign-in was cancelled.',
    _ => 'Something went wrong. Please try again.',
  };

  Row dividerRow() => Row(
    children: [
      Expanded(child: Divider(thickness: 1, color: AppColors.outline)),
      const SizedBox(width: 16),
      Text('Or', style: AppStyles.medium16.copyWith(color: AppColors.primary)),
      const SizedBox(width: 16),
      Expanded(child: Divider(thickness: 1, color: AppColors.outline)),
    ],
  );

  Widget loginRegisterWithGoogleButton() => YallaButton(
    bgColor: AppColors.surface,
    onPressed: _isBusy ? () {} : () => _submit(google: true),
    icon: AppImages.google,
    text: Text(
      _isGoogleLoading ? 'Connecting...' : 'Continue with Google',
      style: AppStyles.medium18.copyWith(color: AppColors.primary),
    ),
  );

  Row loginRegisterSwitchButton(BuildContext context, bool isRegister) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        isRegister ? 'Already have an account? ' : 'Don’t have an account? ',
        style: AppStyles.regular14.copyWith(color: AppColors.textSecondary),
      ),
      GestureDetector(
        onTap: _isBusy
            ? null
            : () {
                context.read<UserProvider>().clearError();
                if (isRegister) {
                  Navigator.popUntil(context, (route) => route.isFirst);
                } else {
                  Navigator.push(context, AppRoutes.accountType());
                }
              },
        child: Text(
          isRegister ? 'Login' : 'Sign Up',
          style: AppStyles.semiBold14.copyWith(
            decoration: TextDecoration.underline,
            color: AppColors.primary,
            decorationColor: AppColors.primary,
          ),
        ),
      ),
    ],
  );

  Widget loginRegisterButton(String buttonText) => YallaButton(
    onPressed: _isBusy ? () {} : () => _submit(google: false),
    text: Text(
      _isSubmitting ? 'Please wait...' : buttonText,
      style: AppStyles.medium20.copyWith(color: AppColors.onPrimary),
    ),
  );

  Align forgetPasswordButton(BuildContext context) => Align(
    alignment: Alignment.centerRight,
    child: GestureDetector(
      onTap: _isBusy
          ? null
          : () {
              context.read<UserProvider>().clearError();
              Navigator.push(context, AppRoutes.forgetPassword());
            },
      child: Text(
        'Forget Password?',
        style: AppStyles.semiBold14.copyWith(
          decoration: TextDecoration.underline,
          color: AppColors.primary,
          decorationColor: AppColors.primary,
        ),
      ),
    ),
  );

  YallaTextField confirmPasswordField() => YallaTextField(
    label: 'Confirm your password',
    prefixIcon: AppIcons.lock,
    suffixIcon: AppIcons.eye,
    suffixIconInactive: AppIcons.eyeSlash,
    controller: widget.controllers['confirmPassword'],
    obscureText: true,
    textInputAction: TextInputAction.done,
    validator: (value) {
      if (value == null || value.isEmpty) return 'Confirm your password.';
      if (value != widget.controllers['password']!.text) {
        return 'Passwords do not match.';
      }
      return null;
    },
  );

  YallaTextField passwordField(bool isRegister) => YallaTextField(
    label: 'Enter your password',
    prefixIcon: AppIcons.lock,
    suffixIcon: AppIcons.eye,
    suffixIconInactive: AppIcons.eyeSlash,
    obscureText: true,
    textInputAction: isRegister ? TextInputAction.next : TextInputAction.done,
    controller: widget.controllers['password'],
    validator: (value) {
      if (value == null || value.trim().isEmpty) {
        return 'Please enter your password';
      }
      if (value.length < 6) {
        return 'Password must be at least 6 characters';
      }
      if (!RegExp(r'[A-Z]').hasMatch(value)) {
        return 'password must contain uppercase';
      }
      if (!RegExp(r'[a-z]').hasMatch(value)) {
        return 'password must contain lowercase';
      }
      if (!RegExp(r'[0-9]').hasMatch(value)) {
        return 'password must contain number';
      }
      return null;
    },
  );

  YallaTextField emailField() => YallaTextField(
    label: 'Enter your email',
    prefixIcon: AppIcons.mail,
    controller: widget.controllers['email'],
    keyboardType: TextInputType.emailAddress,
    textInputAction: TextInputAction.next,
    validator: (value) {
      if (value == null || value.trim().isEmpty) return 'Enter your email.';
      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
        return 'Enter a valid email address.';
      }
      return null;
    },
  );

  YallaTextField phoneField() => YallaTextField(
    label: 'Enter your phone',
    prefixIcon: AppIcons.phone,
    controller: widget.controllers['phone'],
    keyboardType: TextInputType.phone,
    textInputAction: TextInputAction.next,
    validator: (value) {
      if (value == null || value.trim().isEmpty)
        return 'Enter your phone number.';
      if (!RegExp(r'^[0-9]{11}$').hasMatch(value.trim())) {
        return 'Enter a valid phone number.';
      }
      if (value.trim().length < 11) {
        return 'Enter a valid phone number.';
      }
      return null;
    },
  );

  YallaTextField nameField() => YallaTextField(
    label: 'Enter your name',
    prefixIcon: AppIcons.user,
    controller: widget.controllers['name'],
    textInputAction: TextInputAction.next,
    validator: (value) => value == null || value.trim().length < 2
        ? 'Enter your name (at least 2 characters).'
        : null,
  );
}
