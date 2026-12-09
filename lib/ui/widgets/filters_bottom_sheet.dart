import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_button.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_tap_bar.dart';

class FiltersBottomSheet extends StatefulWidget {
  const FiltersBottomSheet({super.key});

  @override
  State<FiltersBottomSheet> createState() => _FiltersBottomSheetState();
}

class _FiltersBottomSheetState extends State<FiltersBottomSheet> {
  final Set<int> _selectedAreas = {0};
  final Set<int> _selectedRatings = {0};
  final Set<int> _selectedDates = {0};
  final Set<int> _selectedFacilities = {0, 1};

  static const _areas = [
    YallaTapItem(label: 'Maadi'),
    YallaTapItem(label: 'Zamalek'),
    YallaTapItem(label: 'Heliopolis'),
    YallaTapItem(label: 'Nasr City'),
  ];

  static const _ratings = [
    YallaTapItem(label: 'Any'),
    YallaTapItem(label: '4.0+'),
    YallaTapItem(label: '4.5+'),
  ];

  static const _dates = [
    YallaTapItem(label: 'Today'),
    YallaTapItem(label: 'Tomorrow'),
    YallaTapItem(label: 'Pick date'),
  ];

  static const _facilities = [
    YallaTapItem(label: 'Parking'),
    YallaTapItem(label: 'Lights'),
    YallaTapItem(label: 'Showers'),
    YallaTapItem(label: 'Cafe'),
  ];

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final sheetHeight = math.min(566.0, screenHeight * .88).toDouble();

    return Container(
      height: sheetHeight,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filters',
                  style: AppStyles.bold16.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                GestureDetector(
                  onTap: _reset,
                  child: Text(
                    'Reset',
                    style: AppStyles.bold13.copyWith(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _section(
                    'Area',
                    YallaTapBar(
                      items: _areas,
                      selectedIndexes: _selectedAreas,
                      onTap: (index) => _selectSingle(_selectedAreas, index),
                      height: 38,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _section(
                    'Price per hour',
                    const _PriceRangeVisual(),
                    trailing: 'EGP 150 - 700',
                  ),
                  const SizedBox(height: 16),
                  _section(
                    'Minimum rating',
                    YallaTapBar(
                      items: _ratings,
                      selectedIndexes: _selectedRatings,
                      onTap: (index) => _selectSingle(_selectedRatings, index),
                      height: 38,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _section(
                    'Date',
                    YallaTapBar(
                      items: _dates,
                      selectedIndexes: _selectedDates,
                      onTap: (index) => _selectSingle(_selectedDates, index),
                      height: 38,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _section(
                    'Facilities',
                    YallaTapBar(
                      items: _facilities,
                      selectedIndexes: _selectedFacilities,
                      onTap: (index) => _toggle(_selectedFacilities, index),
                      height: 38,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              8,
              16,
              math.max(16.0, bottomInset),
            ),
            child: YallaButton(
              text: Text(
                'Show 12 fields',
                style: AppStyles.medium20.copyWith(color: AppColors.onPrimary),
              ),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, Widget content, {String? trailing}) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppStyles.bold14.copyWith(color: AppColors.textPrimary),
          ),
          if (trailing != null)
            Text(
              trailing,
              style: AppStyles.bold13.copyWith(color: AppColors.primary),
            ),
        ],
      ),
      const SizedBox(height: 8),
      content,
    ],
  );

  void _selectSingle(Set<int> selection, int index) {
    setState(() {
      selection
        ..clear()
        ..add(index);
    });
  }

  void _toggle(Set<int> selection, int index) {
    setState(() {
      if (!selection.add(index)) selection.remove(index);
    });
  }

  void _reset() {
    setState(() {
      _selectedAreas
        ..clear()
        ..add(0);
      _selectedRatings
        ..clear()
        ..add(0);
      _selectedDates
        ..clear()
        ..add(0);
      _selectedFacilities.clear();
    });
  }
}

class _PriceRangeVisual extends StatelessWidget {
  const _PriceRangeVisual();

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 20,
    child: LayoutBuilder(
      builder: (context, constraints) {
        const start = .18;
        const end = .75;
        return Stack(
          alignment: Alignment.centerLeft,
          children: [
            Container(
              height: 6,
              decoration: BoxDecoration(
                color: AppColors.outline,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Positioned(
              left: constraints.maxWidth * start,
              right: constraints.maxWidth * (1 - end),
              child: Container(
                height: 6,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            for (final position in [start, end])
              Positioned(
                left: constraints.maxWidth * position - 10,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        );
      },
    ),
  );
}
