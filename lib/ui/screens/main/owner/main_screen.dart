import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yalla_nel3ab/data/mock_fields.dart';
import 'package:yalla_nel3ab/models/field_dm.dart';
import 'package:yalla_nel3ab/providers/user_provider.dart';
import 'package:yalla_nel3ab/ui/screens/main/shared/profile/profile_tap.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/field_pitch_image.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_bottom_nav_bar.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_scaffold.dart';

class OwnerMainScreen extends StatefulWidget {
  const OwnerMainScreen({super.key});

  @override
  State<OwnerMainScreen> createState() => _OwnerMainScreenState();
}

class _OwnerMainScreenState extends State<OwnerMainScreen> {
  int _selectedIndex = 0;

  static const _navigationItems = [
    YallaBottomNavItem(label: 'Dashboard', icon: AppIcons.dashboardSquare),
    YallaBottomNavItem(label: 'My Fields', icon: AppIcons.field),
    YallaBottomNavItem(label: 'Requests', icon: AppIcons.archive),
    YallaBottomNavItem(label: 'Profile', icon: AppIcons.user),
  ];

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    final tabs = [
      _OwnerDashboardTab(
        ownerName: user?.name,
        onOpenRequests: () => _selectTab(2),
      ),
      const _OwnerFieldsTab(),
      const _OwnerRequestsTab(),
      const ProfileTap(),
    ];

    return YallaScaffold(
      body: IndexedStack(index: _selectedIndex, children: tabs),
      bottomNavigationBar: YallaBottomNavBar(
        items: _navigationItems,
        selectedIndex: _selectedIndex,
        onSelected: _selectTab,
      ),
    );
  }

  void _selectTab(int index) => setState(() => _selectedIndex = index);
}

class _OwnerDashboardTab extends StatelessWidget {
  const _OwnerDashboardTab({
    required this.ownerName,
    required this.onOpenRequests,
  });

  final String? ownerName;
  final VoidCallback onOpenRequests;

  @override
  Widget build(BuildContext context) {
    final name = (ownerName ?? '').trim();
    final displayName = name.isEmpty ? 'there' : name;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 16, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome Back✨',
                      style: AppStyles.regular13.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Hello, $displayName',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.bold20.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const _NotificationButton(),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Overview',
            style: AppStyles.semiBold16.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          const Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _OverviewCard(
                      value: '12',
                      label: 'Bookings this week',
                      valueColor: AppColors.primary,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: _OverviewCard(
                      value: 'EGP 8.4k',
                      label: 'Earnings',
                      valueColor: AppColors.success,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _OverviewCard(
                      value: '3',
                      label: 'Pending requests',
                      valueColor: AppColors.warning,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: _OverviewCard(
                      value: '4',
                      label: 'Active fields',
                      valueColor: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Quick actions',
            style: AppStyles.semiBold16.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          const Row(
            children: [
              Expanded(
                child: _QuickAction(label: 'Add field', icon: AppIcons.add),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _QuickAction(
                  label: 'Availability',
                  icon: AppIcons.calendar,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _QuickAction(
                  label: 'Requests',
                  icon: AppIcons.archive,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Booking requests',
                  style: AppStyles.semiBold16.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onOpenRequests,
                child: Text(
                  'See all',
                  style: AppStyles.semiBold12.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const _BookingRequestCard(
            playerName: 'Omar K.',
            fieldName: 'Camp Nou',
            time: 'Fri 7:00 PM',
          ),
          const SizedBox(height: 8),
          const _BookingRequestCard(
            playerName: 'Salma A.',
            fieldName: 'Smash Padel',
            time: 'Sun 6:00 PM',
          ),
        ],
      ),
    );
  }
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton();

  @override
  Widget build(BuildContext context) => Container(
    width: 42,
    height: 42,
    decoration: BoxDecoration(
      color: AppColors.surface,
      shape: BoxShape.circle,
      border: Border.all(color: AppColors.outline),
    ),
    alignment: Alignment.center,
    child: const SvgAsset(
      asset: AppIcons.notification,
      height: 20,
      color: AppColors.primary,
    ),
  );
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({
    required this.value,
    required this.label,
    required this.valueColor,
  });

  final String value;
  final String label;
  final Color valueColor;

  @override
  Widget build(BuildContext context) => Container(
    height: 66,
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    decoration: BoxDecoration(
      color: AppColors.surface,
      border: Border.all(color: AppColors.outline),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppStyles.bold17.copyWith(color: valueColor),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppStyles.regular12.copyWith(color: AppColors.textSecondary),
        ),
      ],
    ),
  );
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.label, required this.icon});

  final String label;
  final String icon;

  @override
  Widget build(BuildContext context) => Container(
    height: 62,
    decoration: BoxDecoration(
      color: AppColors.surface,
      border: Border.all(color: AppColors.outline),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgAsset(asset: icon, height: 22, color: AppColors.primary),
        const SizedBox(height: 4),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppStyles.regular12.copyWith(color: AppColors.textPrimary),
        ),
      ],
    ),
  );
}

class _BookingRequestCard extends StatelessWidget {
  const _BookingRequestCard({
    required this.playerName,
    required this.fieldName,
    required this.time,
  });

  final String playerName;
  final String fieldName;
  final String time;

  @override
  Widget build(BuildContext context) => Container(
    height: 58,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: AppColors.surface,
      border: Border.all(color: AppColors.outline),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$playerName • $fieldName',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyles.semiBold12.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                time,
                style: AppStyles.regular12.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.warning,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            'Pending',
            style: AppStyles.semiBold12.copyWith(color: AppColors.background),
          ),
        ),
      ],
    ),
  );
}

class _OwnerFieldsTab extends StatelessWidget {
  const _OwnerFieldsTab();

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.only(top: 16, bottom: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'My Fields',
                style: AppStyles.bold22.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            Container(
              height: 36,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const SvgAsset(
                    asset: AppIcons.add,
                    height: 16,
                    color: AppColors.background,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Add',
                    style: AppStyles.semiBold14.copyWith(
                      color: AppColors.background,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        for (final field in MockFields.all) ...[
          _OwnerFieldCard(field: field),
          const SizedBox(height: 12),
        ],
      ],
    ),
  );
}

class _OwnerFieldCard extends StatelessWidget {
  const _OwnerFieldCard({required this.field});

  final FieldDm field;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: AppColors.surface,
      border: Border.all(color: AppColors.outline),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 118,
          width: double.infinity,
          child: FieldPitchImage(field: field, borderRadius: 10),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Text(
                field.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyles.semiBold14.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.success,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Available Today',
                style: AppStyles.semiBold12.copyWith(
                  color: AppColors.background,
                  fontSize: 9,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '${field.sport} • ${field.area} • EGP ${field.price.toStringAsFixed(0)}/hr',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppStyles.regular12.copyWith(color: AppColors.textSecondary),
        ),
      ],
    ),
  );
}

class _OwnerRequestsTab extends StatelessWidget {
  const _OwnerRequestsTab();

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.only(top: 16, bottom: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Booking Requests',
          style: AppStyles.bold22.copyWith(color: AppColors.textPrimary),
        ),
        const SizedBox(height: 16),
        const _RequestListCard(
          playerName: 'Omar K.',
          fieldName: 'Camp Nou',
          time: 'Fri 7:00 PM',
        ),
        const SizedBox(height: 12),
        const _RequestListCard(
          playerName: 'Salma A.',
          fieldName: 'Smash Padel',
          time: 'Sun 6:00 PM',
        ),
      ],
    ),
  );
}

class _RequestListCard extends StatelessWidget {
  const _RequestListCard({
    required this.playerName,
    required this.fieldName,
    required this.time,
  });

  final String playerName;
  final String fieldName;
  final String time;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: AppColors.surface,
      border: Border.all(color: AppColors.outline),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$playerName • $fieldName',
                    style: AppStyles.semiBold14.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: AppStyles.regular12.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.warning,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Pending',
                style: AppStyles.semiBold12.copyWith(
                  color: AppColors.background,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _RequestActionButton(label: 'Reject', isAccept: false),
            ),
            const SizedBox(width: 8),
            Expanded(child: _RequestActionButton(label: 'Accept', isAccept: true)),
          ],
        ),
      ],
    ),
  );
}

class _RequestActionButton extends StatelessWidget {
  const _RequestActionButton({required this.label, required this.isAccept});

  final String label;
  final bool isAccept;

  @override
  Widget build(BuildContext context) => Container(
    height: 38,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: isAccept ? AppColors.success : Colors.transparent,
      border: Border.all(
        color: isAccept ? AppColors.success : AppColors.error,
      ),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      label,
      style: AppStyles.semiBold14.copyWith(
        color: isAccept ? AppColors.background : AppColors.error,
      ),
    ),
  );
}
