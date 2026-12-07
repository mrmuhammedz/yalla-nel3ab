import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:yalla_nel3ab/firebase_options.dart';
import 'package:yalla_nel3ab/providers/user_provider.dart';
import 'package:yalla_nel3ab/services/auth_service.dart';
import 'package:yalla_nel3ab/services/shared_prefs_service.dart';
import 'package:yalla_nel3ab/ui/screens/auth/auth_gate.dart';
import 'package:yalla_nel3ab/ui/screens/onboarding/onboarding_screen.dart';
import 'package:yalla_nel3ab/ui/utils/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await SharedPrefsService.init();
  final authService = AuthService();
  runApp(
    MultiProvider(
      providers: [
        Provider<AuthService>.value(value: authService),
        ChangeNotifierProvider(
          create: (context) =>
              UserProvider(authService: context.read<AuthService>())
                ..restoreSession(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Yalla Nel3ab',
    theme: AppTheme.darkTheme,
    home: SharedPrefsService.isFirstTime
        ? const OnboardingScreen()
        : const AuthGate(),
  );
}
