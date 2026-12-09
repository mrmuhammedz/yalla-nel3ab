import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yalla_nel3ab/models/user_dm.dart';
import 'package:yalla_nel3ab/providers/user_provider.dart';
import 'package:yalla_nel3ab/ui/screens/auth/account_type/account_type_screen.dart';
import 'package:yalla_nel3ab/ui/screens/auth/login/login_screen.dart';
import 'package:yalla_nel3ab/ui/screens/main/player/main_screen.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, provider, _) {
        return switch (provider.status) {
          AuthStatus.restoring => const _LoadingScreen(),
          AuthStatus.signedOut => const LoginScreen(),
          AuthStatus.needsAccountType =>
            const AccountTypeScreen(isCompletingProfile: true),
          AuthStatus.signedIn => provider.user!.role == Role.player
              ? const PlayerMainScreen()
              : _SignedInPlaceholder(user: provider.user!),
          AuthStatus.error => _RestoreError(onRetry: provider.restoreSession),
        };
      },
    );
  }
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(BuildContext context) => const Scaffold(
    backgroundColor: AppColors.background,
    body: Center(child: CircularProgressIndicator()),
  );
}

class _RestoreError extends StatelessWidget {
  const _RestoreError({required this.onRetry});
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Could not load your account.'),
          TextButton(onPressed: onRetry, child: const Text('Try again')),
        ],
      ),
    ),
  );
}

class _SignedInPlaceholder extends StatelessWidget {
  const _SignedInPlaceholder({required this.user});
  final UserDm user;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Welcome ${user.name.isEmpty ? user.email : user.name}'),
          Text(user.role == Role.owner ? 'Field owner account' : 'Player account'),
          TextButton(
            onPressed: () => context.read<UserProvider>().signOut(),
            child: const Text('Log out'),
          ),
        ],
      ),
    ),
  );
}
