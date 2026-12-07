import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_button.dart';

class FiltersBottomSheet extends StatelessWidget {
  const FiltersBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final sheetHeight = math.min(566.0, screenHeight * .88).toDouble();

    return Container(
      height: sheetHeight,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.only(right: 16,left: 16,top: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Filters', style: _headingStyle),
                  GestureDetector(
                    onTap: () {},
                    child: const Text('Reset', style: _limeLabelStyle),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const _SectionLabel('Sport'),
              const SizedBox(height: 8),
              const _HorizontalOptions(
                options: [
                  _FilterOption(
                    'Football',
                    icon: AppIcons.football,
                    selected: true,
                  ),
                  _FilterOption('Padel', icon: AppIcons.padel),
                  _FilterOption('Basketball', icon: AppIcons.basketball),
                  _FilterOption('Volleyball', icon: AppIcons.volleyball),
                  _FilterOption('Tennis', icon: AppIcons.tennis),
                ],
              ),
              const SizedBox(height: 16),
              const _SectionLabel('Area'),
              const SizedBox(height: 8),
              const _HorizontalOptions(
                options: [
                  _FilterOption('Maadi', selected: true),
                  _FilterOption('Zamalek'),
                  _FilterOption('Zamalek'),
                  _FilterOption('Nasr City'),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _SectionLabel('Price per hour'),
                  Text('EGP 150 - 400', style: _limeLabelStyle),
                ],
              ),
              const SizedBox(height: 8),
              const _PriceRangeVisual(),
              const SizedBox(height: 16),
              const _SectionLabel('Minimum rating'),
              const SizedBox(height: 8),
              const _HorizontalOptions(
                options: [
                  _FilterOption('Any', selected: true),
                  _FilterOption('4.0+'),
                  _FilterOption('4.5+'),
                ],
              ),
              const SizedBox(height: 16),
              const _SectionLabel('Date'),
              const SizedBox(height: 8),
              const _HorizontalOptions(
                options: [
                  _FilterOption('Today', selected: true),
                  _FilterOption('Tomorrow'),
                  _FilterOption('Pick date'),
                ],
              ),
              const SizedBox(height: 16),
              const _SectionLabel('Facilities'),
              const SizedBox(height: 8),
              const _HorizontalOptions(
                options: [
                  _FilterOption('Parking', selected: true),
                  _FilterOption('Lights', selected: true),
                  _FilterOption('Showers'),
                  _FilterOption('Cafe'),
                ],
              ),
              const SizedBox(height: 16),
              YallaButton(
                text: Text(
                  'Show 12 fields',
                  style: AppStyles.medium20.copyWith(
                    color: AppColors.onPrimary,
                  ),
                ),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

const _headingStyle = TextStyle(
  color: AppColors.textPrimary,
  fontSize: 16,
  height: 20 / 16,
  fontWeight: FontWeight.w600,
);

const _limeLabelStyle = TextStyle(
  color: AppColors.primary,
  fontSize: 13,
  height: 16 / 13,
  fontWeight: FontWeight.w600,
);

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      color: AppColors.textPrimary,
      fontSize: 14,
      height: 17 / 14,
      fontWeight: FontWeight.w600,
    ),
  );
}

class _FilterOption {
  const _FilterOption(this.label, {this.icon, this.selected = false});

  final String label;
  final String? icon;
  final bool selected;
}

class _HorizontalOptions extends StatelessWidget {
  const _HorizontalOptions({required this.options});

  final List<_FilterOption> options;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 38,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: options.length,
      separatorBuilder: (_, _) => const SizedBox(width: 8),
      itemBuilder: (context, index) {
        final option = options[index];
        final foreground = option.selected
            ? AppColors.background
            : AppColors.textPrimary;
        return Container(
          height: 38,
          padding: EdgeInsets.symmetric(
            horizontal: option.icon == null ? 16 : 12,
          ),
          decoration: BoxDecoration(
            color: option.selected ? AppColors.primary : AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: option.selected ? AppColors.primary : AppColors.outline,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (option.icon != null) ...[
                SvgAsset(
                  asset: option.icon!,
                  height: 22,
                  color: option.selected ? Colors.white : AppColors.primary,
                ),
                const SizedBox(width: 8),
              ],
              Text(
                option.label,
                style: TextStyle(
                  color: foreground,
                  fontSize: 16,
                  height: 20 / 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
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
