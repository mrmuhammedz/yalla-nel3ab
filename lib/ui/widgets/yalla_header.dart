import 'package:flutter/material.dart';

class YallaHeader extends StatelessWidget {
  final Widget? leading;
  final Widget? center;
  final Widget? action;

  const YallaHeader({super.key, this.leading, this.center, this.action});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 32,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ?center,
          if (leading != null)
            Align(alignment: AlignmentGeometry.centerStart, child: leading),
          if (action != null)
            Align(alignment: AlignmentGeometry.centerEnd, child: action),
        ],
      ),
    );
  }
}
