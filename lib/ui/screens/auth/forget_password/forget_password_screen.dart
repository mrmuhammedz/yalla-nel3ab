import 'package:flutter/material.dart';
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
            onPressed: () {},
            text: Text(
              'Send reset link',
              style: AppStyles.medium20.copyWith(color: AppColors.onPrimary),
            ),
          ),
          SizedBox(height: 16),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _mailController.dispose();
    super.dispose();
  }
}
