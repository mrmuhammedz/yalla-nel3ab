import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/ui/widgets/login_register_screen.dart';

class SignUpScreen extends StatelessWidget {
  final Role role;
  const SignUpScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    final Map<String, TextEditingController> controllers = {
      "name": TextEditingController(),
      "email": TextEditingController(),
      "password": TextEditingController(),
      "confirmPassword": TextEditingController(),
    };
    // final Map<String, String> errorMessages = {
    //   "name": "",
    //   "email": "",
    //   "password": "",
    //   "confirmPassword": "",
    //   "default": "",
    // };
    // final _formKey = GlobalKey<FormState>();

    return LoginRegisterScreen(
      mode: AuthMode.register,
      onTap: () {},
      controllers: controllers,
      role: role,
      // errorMessages: errorMessages,
      // formKey: formKey,
    );
  }
}

enum Role { owner, player }