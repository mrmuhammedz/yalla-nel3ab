import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yalla_nel3ab/providers/user_provider.dart';
import 'package:yalla_nel3ab/ui/widgets/login_register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return LoginRegisterScreen(
      mode: AuthMode.login,
      controllers: {'email': _emailController, 'password': _passwordController},
      onTap: () => context.read<UserProvider>().loginWithEmailAndPassword(
        email: _emailController.text,
        password: _passwordController.text,
      ),
      onGoogleTap: () => context.read<UserProvider>().signInWithGoogle(),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
