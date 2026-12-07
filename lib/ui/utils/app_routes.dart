import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/models/user_dm.dart';
import 'package:yalla_nel3ab/ui/screens/auth/auth_gate.dart';
import 'package:yalla_nel3ab/ui/screens/auth/account_type/account_type_screen.dart';
import 'package:yalla_nel3ab/ui/screens/auth/forget_password/forget_password_screen.dart';
import 'package:yalla_nel3ab/ui/screens/auth/login/login_screen.dart';
import 'package:yalla_nel3ab/ui/screens/auth/sign_up/sign_up_screen.dart';
import 'package:yalla_nel3ab/ui/screens/onboarding/onboarding_screen.dart';

abstract final class AppRoutes {
  static MaterialPageRoute authGate() =>
      MaterialPageRoute(builder: (_) => const AuthGate());

  static MaterialPageRoute onBoarding() =>
      MaterialPageRoute(builder: (_) => const OnboardingScreen());
  static MaterialPageRoute accountType() =>
      MaterialPageRoute(builder: (_) => const AccountTypeScreen());
  static MaterialPageRoute login() =>
      MaterialPageRoute(builder: (_) => const LoginScreen());
  static MaterialPageRoute register(Role role) =>
      MaterialPageRoute(builder: (_) => SignUpScreen(role: role));
  static MaterialPageRoute forgetPassword() =>
      MaterialPageRoute(builder: (_) => const ForgetPasswordScreen());
}
