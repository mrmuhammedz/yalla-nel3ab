
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yalla_nel3ab/models/user_dm.dart';
import 'package:yalla_nel3ab/providers/user_provider.dart';
import 'package:yalla_nel3ab/ui/screens/main/player/taps/profile/edit_password_screen.dart';
import 'package:yalla_nel3ab/ui/screens/main/player/taps/profile/edit_profile_screen.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_badge.dart';

class ProfileTap extends StatelessWidget {
  const ProfileTap({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final user = userProvider.user;
    final name = user?.name.trim().isNotEmpty == true ? user!.name : 'Guest';
    final photoUrl = user?.photoUrl?.trim();
    final contactDetails = [user?.email, user?.phone]
        .where((value) => value != null && value.trim().isNotEmpty)
        .join(' • ');

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          Text(
            'Profile',
            style: AppStyles.semiBold18.copyWith(
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Center(
            child: CircleAvatar(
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
                          errorBuilder: (_, _, _) => _ProfileInitials(name: name),
                        ),
                      ),
                    )
                  : _ProfileInitials(name: name),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            name,
            style: AppStyles.bold20.copyWith(
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            contactDetails,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.regular14.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Center(
            child: YallaBadge(text: user?.role == Role.owner ? 'Field Owner' : 'Player', bgColor: AppColors.primary),
            ),
          const SizedBox(height: 16),
          optionRow(
            text: 'Edit profile',
            leadingIcon: AppIcons.user,
            action: SvgAsset(
              asset: AppIcons.arrowRight,
              color: AppColors.primary,
            ),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const EditProfileScreen(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          optionRow(
            text: 'change password',
            leadingIcon: AppIcons.lock,
            action: SvgAsset(
              asset: AppIcons.arrowRight,
              color: AppColors.primary,
            ),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const EditPasswordScreen(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          optionRow(
            text: 'Dark mode',
            leadingIcon: AppIcons.moon,
            action: const _DarkModeSwitch(),
          ),
          const SizedBox(height: 16),
          optionRow(
            text: 'Language',
            leadingIcon: AppIcons.globe,
            action: Text(
              'English',
              style: AppStyles.regular13.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          optionRow(
            text: 'Logout',
            action: SvgAsset(
              asset: AppIcons.logout,
              color: AppColors.error,
            ),
            isDestructive: true,
            onTap: () => logoutDialog(context, userProvider: userProvider),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Future<void> logoutDialog(
    BuildContext context, {
    required UserProvider userProvider,
  }) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Logout',
          style: AppStyles.semiBold18.copyWith(color: AppColors.textPrimary),
        ),
        content: Text(
          'Are you sure you want to log out?',
          style: AppStyles.regular14.copyWith(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              'Cancel',
              style: AppStyles.semiBold14.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              'Confirm',
              style: AppStyles.semiBold14.copyWith(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await userProvider.signOut();
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not log out. Try again.')),
        );
      }
    }
  }

  Widget optionRow({
    required String text,
    required Widget action,
    String? leadingIcon,
    bool isDestructive = false,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isDestructive ? AppColors.error : AppColors.outline),
          color: isDestructive ? AppColors.error.withValues(alpha: .05) : AppColors.surface,
        ),
        child: Row(
          children: [
            if (leadingIcon != null) ...[
              SvgAsset(
                asset: leadingIcon,
                height: 24,
                color: AppColors.primary,
              ),
              const SizedBox(width: 16),
            ],
            Text(
              text,
              style: AppStyles.medium16.copyWith(
                color: isDestructive ? AppColors.error : AppColors.textPrimary,
              ),
            ),
            const Spacer(),
            action,
          ],
        ),
      ),
    );
  }
}

class _ProfileInitials extends StatelessWidget {
  const _ProfileInitials({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty);
    final initials = parts.take(2).map((part) => part[0].toUpperCase()).join();

    return Text(
      initials.isEmpty ? 'G' : initials,
      style: AppStyles.semiBold24.copyWith(color: AppColors.primary),
    );
  }
}

class _DarkModeSwitch extends StatelessWidget {
  const _DarkModeSwitch();

  @override
  Widget build(BuildContext context) => Container(
    width: 36,
    height: 20,
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(10),
    ),
    alignment: Alignment.centerRight,
    child: const DecoratedBox(
      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      child: SizedBox(width: 14, height: 14),
    ),
  );
}
