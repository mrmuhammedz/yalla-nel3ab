import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yalla_nel3ab/providers/user_provider.dart';
import 'package:yalla_nel3ab/services/auth_service.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_button.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_header.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_scaffold.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_sec_button.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_text_field.dart';

class EditPasswordScreen extends StatefulWidget {
  const EditPasswordScreen({super.key});

  @override
  State<EditPasswordScreen> createState() => _EditPasswordScreenState();
}

class _EditPasswordScreenState extends State<EditPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => YallaScaffold(
    body: Column(
      children: [
        const SizedBox(height: 16),
        YallaHeader(
          leading: YallaSecButton(
            onTap: () => Navigator.of(context).maybePop(),
            child: const SvgAsset(asset: AppIcons.arrowLeft),
          ),
          center: Text(
            'Change Password',
            style: AppStyles.semiBold18.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  _passwordField(
                    label: 'Current Password',
                    hint: 'Enter current password',
                    controller: _currentPasswordController,
                    action: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your current password.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  _passwordField(
                    label: 'New Password',
                    hint: 'Enter new password',
                    controller: _newPasswordController,
                    action: TextInputAction.next,
                    validator: _validateNewPassword,
                  ),
                  const SizedBox(height: 24),
                  _passwordField(
                    label: 'Confirm New Password',
                    hint: 'Enter confirm new password',
                    controller: _confirmPasswordController,
                    action: TextInputAction.done,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your new password.';
                      }
                      if (value != _newPasswordController.text) {
                        return 'Passwords do not match.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  _passwordRequirements(),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _errorMessage!,
                      textAlign: TextAlign.center,
                      style: AppStyles.regular13.copyWith(
                        color: AppColors.error,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        SizedBox(
          width: double.infinity,
          child: YallaButton(
            onPressed: _isLoading ? () {} : _updatePassword,
            text: _isLoading
                ? const SizedBox.square(
                    dimension: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.background,
                    ),
                  )
                : Text(
                    'Update',
                    style: AppStyles.semiBold18.copyWith(
                      color: AppColors.background,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    ),
  );

  Widget _passwordField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required TextInputAction action,
    required String? Function(String?) validator,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: AppStyles.semiBold14.copyWith(color: AppColors.textPrimary),
      ),
      const SizedBox(height: 8),
      YallaTextField(
        hintText: hint,
        controller: controller,
        validator: validator,
        textInputAction: action,
        obscureText: true,
        suffixIcon: AppIcons.eye,
        suffixIconInactive: AppIcons.eyeSlash,
      ),
    ],
  );

  String? _validateNewPassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your new password.';
    if (value.length < 6) return 'Password must be at least 6 characters.';
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain an uppercase letter.';
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Password must contain a lowercase letter.';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must contain a number.';
    }
    return null;
  }

  Widget _passwordRequirements() => ValueListenableBuilder<TextEditingValue>(
    valueListenable: _newPasswordController,
    builder: (context, value, _) {
      final password = value.text;
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.outline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Password requirements',
              style: AppStyles.semiBold16.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            _requirement('At least 6 characters.', password.length >= 6),
            const SizedBox(height: 4),
            _requirement(
              'At least one uppercase letter.',
              RegExp(r'[A-Z]').hasMatch(password),
            ),
            const SizedBox(height: 4),
            _requirement(
              'At least one lowercase letter.',
              RegExp(r'[a-z]').hasMatch(password),
            ),
            const SizedBox(height: 4),
            _requirement(
              'At least one number.',
              RegExp(r'[0-9]').hasMatch(password),
            ),
          ],
        ),
      );
    },
  );

  Widget _requirement(String text, bool isValid) => Row(
    children: [
      Expanded(
        child: Text(
          text,
          style: AppStyles.regular13.copyWith(
            color: isValid ? AppColors.success : AppColors.textSecondary,
          ),
        ),
      ),
      const SizedBox(width: 12),
      Icon(
        isValid ? Icons.check_circle : Icons.circle,
        size: 12,
        color: isValid ? AppColors.success : AppColors.textSecondary,
      ),
    ],
  );

  Future<void> _updatePassword() async {
    if (_isLoading || !(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await context.read<UserProvider>().updatePassword(
        currentPassword: _currentPasswordController.text,
        newPassword: _newPasswordController.text,
      );
      if (!mounted) return;
      Navigator.of(context).pop();
    } on AuthException catch (error) {
      if (mounted) {
        setState(() {
          _errorMessage = switch (error.code) {
            'wrong-password' || 'invalid-credential' =>
              'Your current password is incorrect.',
            'weak-password' => 'Please choose a stronger password.',
            'password-provider-unavailable' =>
              'Password changes are not available for this account.',
            _ => 'Could not update your password. Try again.',
          };
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _errorMessage = 'Could not update your password. Try again.');
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}
