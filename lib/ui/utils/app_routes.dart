import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/ui/screens/auth/account_type/account_type_screen.dart';
import 'package:yalla_nel3ab/ui/screens/onboarding/onboarding_screen.dart';

abstract final class AppRoutes {
  static MaterialPageRoute onBoarding() =>
      MaterialPageRoute(builder: (_) => const OnboardingScreen());
  static MaterialPageRoute accountType() =>
      MaterialPageRoute(builder: (_) => const AccountTypeScreen());
}
