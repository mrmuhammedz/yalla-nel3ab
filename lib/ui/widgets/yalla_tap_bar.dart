import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/models/sport_dm.dart';

import 'sport_tap.dart';

class YallaTapBar extends StatefulWidget {
  final Function(int index) onTap;
  final List<SportDm> _sports;

  const YallaTapBar({super.key, required this._sports, required this.onTap});

  @override
  State<YallaTapBar> createState() => _YallaTapBarState();
}

class _YallaTapBarState extends State<YallaTapBar> {
  int _selectedSport = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        clipBehavior: Clip.none,
        scrollDirection: Axis.horizontal,
        itemCount: widget._sports.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) => SportTap(
          sport: widget._sports[index],
          selected: _selectedSport == index,
          onTap: () => setState(() {
            widget.onTap(index);
            _selectedSport = index;
          }),
        ),
      ),
    );
  }
}
