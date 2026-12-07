import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';

class YallaScaffold extends StatelessWidget {
  final Widget body;
  final Widget? bottomNavigationBar;

  const YallaScaffold({
    super.key,
    required this.body,
    this.bottomNavigationBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: body,
        ),
      ),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
