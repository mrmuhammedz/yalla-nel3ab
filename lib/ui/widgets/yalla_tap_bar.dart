import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';

class YallaTapItem {
  final String label;
  final String? icon;

  const YallaTapItem({required this.label, this.icon});
}

class YallaTapBar extends StatelessWidget {
  final List<YallaTapItem> items;
  final Set<int> selectedIndexes;
  final ValueChanged<int> onTap;
  final double height;
  final double spacing;

  const YallaTapBar({
    super.key,
    required this.items,
    required this.selectedIndexes,
    required this.onTap,
    this.height = 40,
    this.spacing = 8,
  });

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    child: ListView.separated(
      clipBehavior: Clip.none,
      scrollDirection: Axis.horizontal,
      itemCount: items.length,
      separatorBuilder: (_, _) => SizedBox(width: spacing),
      itemBuilder: (context, index) {
        final item = items[index];
        final selected = selectedIndexes.contains(index);
        final foreground = selected
            ? AppColors.background
            : AppColors.textPrimary;

        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => onTap(index),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: height,
              padding: EdgeInsets.symmetric(
                horizontal: item.icon == null ? 16 : 12,
              ),
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: selected ? AppColors.primary : AppColors.outline,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (item.icon != null) ...[
                    SvgAsset(
                      asset: item.icon!,
                      height: 22,
                      color: selected
                          ? AppColors.background
                          : AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    item.label,
                    style: AppStyles.medium16.copyWith(color: foreground),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}
