import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yalla_nel3ab/models/user_dm.dart';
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

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final UserDm? _initialUser;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initialUser = context.read<UserProvider>().user;
    _nameController = TextEditingController(text: _initialUser?.name ?? '');
    _emailController = TextEditingController(text: _initialUser?.email ?? '');
    _phoneController = TextEditingController(text: _initialUser?.phone ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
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
            'Edit Profile',
            style: AppStyles.semiBold18.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              children: [
                const SizedBox(height: 16),
                _profilePhoto(),
                const SizedBox(height: 24),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _field(
                        label: 'Full Name',
                        hint: 'Enter your name',
                        controller: _nameController,
                        icon: AppIcons.user,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your name.';
                          }
                          if (value.trim().length < 2) {
                            return 'Name must be at least 2 characters.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      _field(
                        label: 'Email',
                        hint: 'Enter your email',
                        controller: _emailController,
                        icon: AppIcons.mail,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          final email = value?.trim() ?? '';
                          if (email.isEmpty) return 'Please enter your email.';
                          if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
                            return 'Please enter a valid email.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      _field(
                        label: 'Phone',
                        hint: 'Enter your phone',
                        controller: _phoneController,
                        icon: AppIcons.phone,
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.done,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your phone number.';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
                if (_errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _errorMessage!,
                    textAlign: TextAlign.center,
                    style: AppStyles.regular13.copyWith(color: AppColors.error),
                  ),
                ],
              ],
            ),
          ),
        ),
        SizedBox(
          width: double.infinity,
          child: YallaButton(
            onPressed: _isLoading ? () {} : _updateProfile,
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

  Widget _profilePhoto() {
    final photoUrl = _initialUser?.photoUrl?.trim();
    final name = _initialUser?.name ?? '';
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: AppColors.elevated,
              child: photoUrl != null && photoUrl.isNotEmpty
                  ? ClipOval(
                      child: SizedBox(
                        width: 96,
                        height: 96,
                        child: Image.network(
                          photoUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => _Initials(name: name),
                        ),
                      ),
                    )
                  : _Initials(name: name),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.outline),
                ),
                alignment: Alignment.center,
                child: const SvgAsset(
                  asset: AppIcons.camera,
                  height: 18,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Change photo',
          style: AppStyles.regular13.copyWith(color: AppColors.primary),
        ),
      ],
    );
  }

  Widget _field({
    required String label,
    required String hint,
    required TextEditingController controller,
    required String icon,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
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
        prefixIcon: icon,
        controller: controller,
        validator: validator,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
      ),
    ],
  );

  Future<void> _updateProfile() async {
    if (_isLoading || !(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final userProvider = context.read<UserProvider>();
    final emailChanged =
        _emailController.text.trim() != (_initialUser?.email ?? '');
    final messenger = ScaffoldMessenger.of(context);

    try {
      if (emailChanged) {
        await userProvider.sendEmailUpdateVerification(
          _emailController.text.trim(),
        );
      }
      await userProvider.updateProfile(
        name: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
      );

      if (!mounted) return;
      Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            emailChanged
                ? 'Profile updated. Verify your new email to complete the change.'
                : 'Profile updated successfully.',
          ),
        ),
      );
    } catch (_) {
      if (mounted) {
        setState(() => _errorMessage = 'Could not update your profile. Try again.');
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}

class _Initials extends StatelessWidget {
  const _Initials({required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    final initials = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part[0].toUpperCase())
        .join();
    return Text(
      initials.isEmpty ? 'G' : initials,
      style: AppStyles.semiBold24.copyWith(color: AppColors.primary),
    );
  }
}
