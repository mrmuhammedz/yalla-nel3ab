import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yalla_nel3ab/providers/user_provider.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_button.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_header.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_scaffold.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_sec_button.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_text_field.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _mailController = TextEditingController();
  bool _isSending = false;

  @override
  Widget build(BuildContext context) {
    return YallaScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16),
          YallaHeader(
            leading: YallaSecButton(
              onTap: () => Navigator.of(context).maybePop(),
              child: SvgAsset(asset: AppIcons.arrowLeft),
            ),
            center: Text(
              'Forgot password',
              style: AppStyles.bold17.copyWith(color: AppColors.textPrimary),
            ),
          ),
          SizedBox(height: 24),
          Text(
            'Reset your password',
            style: AppStyles.bold24.copyWith(color: AppColors.textPrimary),
          ),
          const SizedBox(height: 4),
          Text(
            "We'll email you a link to reset it.",
            style: AppStyles.regular14.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 48),
          Text('Email', style: AppStyles.medium16.copyWith(color: AppColors.textPrimary)),
          const SizedBox(height: 8),
          YallaTextField(
            hintText: 'Enter your email',
            controller: _mailController,
            keyboardType: TextInputType.emailAddress,
            prefixIcon: AppIcons.mail,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 24),
          YallaButton(
            onPressed: _isSending ? () {} : _sendResetLink,
            text: Text(
              _isSending ? 'Sending...' : 'Send reset link',
              style: AppStyles.medium20.copyWith(color: AppColors.onPrimary),
            ),
          ),
          SizedBox(height: 16),
        ],
      ),
    );
  }

  Future<void> _sendResetLink() async {
    final email = _mailController.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid email address.')),
      );
      return;
    }
    setState(() => _isSending = true);
    try {
      await context.read<UserProvider>().sendPasswordResetEmail(email);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password reset link sent. Check your email.')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not send the reset link. Try again.')),
      );
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  @override
  void dispose() {
    _mailController.dispose();
    super.dispose();
  }
}
