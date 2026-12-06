import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/ui/widgets/login_register_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, TextEditingController> controllers = {
      "email": TextEditingController(),
      "password": TextEditingController(),
    };
    // final Map<String, String> errorMessages = {
    //   "email": "",
    //   "password": "",
    //   "default": "",
    // };
    // final _formKey = GlobalKey<FormState>();

    return LoginRegisterScreen(
      mode: AuthMode.login,
      onTap: () {},
      controllers: controllers,
      // errorMessages: errorMessages,
      // formKey: formKey,
    );
  }
}