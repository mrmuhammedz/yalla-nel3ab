import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_button.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_header.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_scaffold.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_sec_button.dart';

class AccountTypeScreen extends StatefulWidget {
  const AccountTypeScreen({super.key});

  @override
  State<AccountTypeScreen> createState() => _AccountTypeScreenState();
}

class _AccountTypeScreenState extends State<AccountTypeScreen> {
  _AccountType _selected = _AccountType.player;

  @override
  Widget build(BuildContext context) {
    return YallaScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          buildHeader(context),
          const SizedBox(height: 24),
          Text(
            'How will you use Yalla Nel3ab?',
            style: AppStyles.bold24.copyWith(color: AppColors.textPrimary),
          ),
          const SizedBox(height: 4),
          Text(
            "You can't change this later without support.",
            style: AppStyles.regular14.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 24),
          accountTypeCard(
            icon: AppIcons.user,
            title: 'Player',
            description: 'Find fields, book slots and manage your bookings.',
            selected: _selected == _AccountType.player,
            onTap: () => setState(() => _selected = _AccountType.player),
          ),
          const SizedBox(height: 24),
          accountTypeCard(
            icon: AppIcons.field,
            title: 'Field Owner',
            description:
                'List your fields, set availability and accept requests.',
            selected: _selected == _AccountType.owner,
            onTap: () => setState(() => _selected = _AccountType.owner),
          ),
          const Spacer(),
          YallaButton(
            onPressed: () {},
            text: Text(
              'Continue',
              style: AppStyles.medium20.copyWith(color: AppColors.onPrimary),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  YallaHeader buildHeader(BuildContext context) {
    return YallaHeader(
          leading: YallaSecButton(
            onTap: () => Navigator.of(context).maybePop(),
            child: const SvgAsset(asset: AppIcons.arrowLeft),
          ),
          center: Text(
            'Choose account type',
            style: AppStyles.bold17.copyWith(color: AppColors.textPrimary),
          ),
        );
  }

  Widget accountTypeCard({
    required String icon,
    required String title,
    required String description,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        width: double.infinity,
        height: 176,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.outline,
            width: selected ? 2 : 1,
            strokeAlign: BorderSide.strokeAlignOutside,
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Align(
              alignment: AlignmentGeometry.topLeft,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.elevated,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: SvgAsset(asset: icon, height: 24,),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppStyles.bold20.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        description,
                        style: AppStyles.regular14.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Align(
              alignment: AlignmentGeometry.topRight,
              child: SizedBox(
                width: 24,
                height: 24,
                child: selected
                    ? const DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      )
                    : DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.outline,
                            width: 2,
                          ),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _AccountType { player, owner }
