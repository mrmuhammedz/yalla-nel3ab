import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yalla_nel3ab/models/user_dm.dart';
import 'package:yalla_nel3ab/providers/user_provider.dart';
import 'package:yalla_nel3ab/ui/widgets/login_register_screen.dart';

class SignUpScreen extends StatefulWidget {
  final Role role;

  const SignUpScreen({super.key, required this.role});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final Map<String, TextEditingController> _controllers = {
    'name': TextEditingController(),
    'email': TextEditingController(),
    'phone': TextEditingController(),
    'password': TextEditingController(),
    'confirmPassword': TextEditingController(),
  };

  @override
  Widget build(BuildContext context) {
    return LoginRegisterScreen(
      mode: AuthMode.register,
      role: widget.role,
      controllers: _controllers,
      onTap: () => context.read<UserProvider>().createUserWithEmailAndPassword(
        name: _controllers['name']!.text,
        email: _controllers['email']!.text,
        phone: _controllers['phone']!.text,
        password: _controllers['password']!.text,
        role: widget.role,
      ),
      onGoogleTap: () => context.read<UserProvider>().signInWithGoogle(
        initialRole: widget.role,
      ),
    );
  }

  @override
  void dispose() {
    _controllers.forEach((key, controller) => controller.dispose());
    super.dispose();
  }
}
