import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/models/field_dm.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/field_pitch_image.dart';
import 'package:yalla_nel3ab/ui/widgets/field_favorite_button.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_badge.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_sec_button.dart';

class FieldDetailsScreen extends StatefulWidget {
  final FieldDm field;
  final String heroSourceScreen;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const FieldDetailsScreen({
    super.key,
    required this.field,
    required this.heroSourceScreen,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  State<FieldDetailsScreen> createState() => _FieldDetailsScreenState();
}

class _FieldDetailsScreenState extends State<FieldDetailsScreen> {
  static const _expandedHeroHeight = 210.0;
  late bool _isFavorite;
  late final ScrollController _scrollController;
  bool _isAppBarCollapsed = false;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
    _scrollController = ScrollController()..addListener(_handleScroll);
  }

  void _handleScroll() {
    final isCollapsed =
        _scrollController.hasClients &&
        _scrollController.offset >= _expandedHeroHeight - kToolbarHeight;
    if (isCollapsed != _isAppBarCollapsed) {
      setState(() => _isAppBarCollapsed = isCollapsed);
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final field = widget.field;
    final price = field.price.split('/').first;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: _expandedHeroHeight,
            collapsedHeight: kToolbarHeight,
            backgroundColor: AppColors.background,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            automaticallyImplyLeading: false,
            titleSpacing: 0,
            centerTitle: true,
            title: AnimatedOpacity(
              opacity: _isAppBarCollapsed ? 1 : 0,
              duration: const Duration(milliseconds: 160),
              child: Text(
                field.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyles.semiBold16.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            flexibleSpace: ClipRect(
              child: AnimatedBuilder(
                animation: _scrollController,
                builder: (context, _) {
                  final collapseDistance = _expandedHeroHeight - kToolbarHeight;
                  final collapseProgress = _scrollController.hasClients
                      ? (_scrollController.offset / collapseDistance).clamp(
                          0.0,
                          1.0,
                        )
                      : 0.0;

                  return Opacity(
                    opacity: 1 - collapseProgress,
                    child: Hero(
                      tag: fieldHeroTag(field, widget.heroSourceScreen),
                      child: FieldPitchImage(field: field),
                    ),
                  );
                },
              ),
            ),
            leading: Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 16),
                child: YallaSecButton(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: SvgAsset(asset: AppIcons.arrowLeft),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: FieldFavoriteButton(
                  isFavorite: _isFavorite,
                  onTap: () {
                    setState(() => _isFavorite = !_isFavorite);
                    widget.onFavoriteTap();
                  },
                ),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      field.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.bold22.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        YallaBadge(
                          text: field.sport,
                          bgColor: AppColors.primary,
                        ),
                        const Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              field.price,
                              style: AppStyles.bold16.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '★ 4.8',
                              style: AppStyles.bold14.copyWith(
                                color: AppColors.warning,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const _SectionTitle('Location'),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const SvgAsset(
                          asset: AppIcons.location,
                          height: 22,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${field.area}, Road 9 • 2.4 km',
                          style: AppStyles.regular13.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      height: 100,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.elevated,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Map preview',
                        style: AppStyles.regular13.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '5-a-side pitch with artificial turf and floodlights. '
                      'Great for evening games. (Description)',
                      style: AppStyles.regular13.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const _SectionTitle('Facilities'),
                    const SizedBox(height: 8),
                    const Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _FacilityChip(label: 'Parking'),
                        _FacilityChip(label: 'Lights'),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const _SectionTitle("Today's slots"),
                    const SizedBox(height: 12),
                    const _TimeSlots(),
                    const SizedBox(height: 16),
                    const _OwnerContact(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BookingBar(price: price),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);
  final String title;

  @override
  Widget build(BuildContext context) => Text(
    title,
    style: AppStyles.semiBold14.copyWith(color: AppColors.textPrimary),
  );
}

class _FacilityChip extends StatelessWidget {
  const _FacilityChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    height: 36,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(16),
    ),
    alignment: Alignment.center,
    child: Text(
      label,
      style: AppStyles.medium16.copyWith(color: AppColors.background),
    ),
  );
}

class _TimeSlots extends StatelessWidget {
  const _TimeSlots();

  static const _slots = [
    ('5 PM', false),
    ('6 PM', true),
    ('7 PM', true),
    ('8 PM', true),
    ('9 PM', false),
    ('10 PM', true),
  ];

  @override
  Widget build(BuildContext context) => GridView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: _slots.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      mainAxisExtent: 40,
    ),
    itemBuilder: (context, index) {
      final (time, available) = _slots[index];
      return Container(
        decoration: BoxDecoration(
          color: available ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: available ? AppColors.primary : AppColors.outline,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          available ? time : '$time • Booked',
          style: TextStyle(
            color: available ? AppColors.background : AppColors.textSecondary,
            fontSize: available ? 14 : 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    },
  );
}

class _OwnerContact extends StatefulWidget {
  const _OwnerContact();

  @override
  State<_OwnerContact> createState() => _OwnerContactState();
}

class _OwnerContactState extends State<_OwnerContact> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      InkWell(
        onTap: () => setState(() => _isExpanded = !_isExpanded),
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedRotation(
                turns: _isExpanded ? .5 : 0,
                duration: const Duration(milliseconds: 220),
                child: const Icon(
                  Icons.arrow_drop_down,
                  size: 18,
                  color: AppColors.primary,
                ),
              ),
              Text(
                'Contact Owner',
                style: AppStyles.medium16.copyWith(color: AppColors.primary),
              ),
            ],
          ),
        ),
      ),
      AnimatedSize(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeInOut,
        alignment: Alignment.topCenter,
        child: _isExpanded
            ? Padding(
                padding: const EdgeInsets.only(left: 10, top: 4),
                child: Text(
                  'Owner: Ahmed S.\nPhone:  +201123456789\nMail:  m@email.com',
                  style: AppStyles.regular12.copyWith(
                    color: AppColors.textSecondary,
                    height: 2,
                  ),
                ),
              )
            : const SizedBox(width: double.infinity),
      ),
    ],
  );
}

class _BookingBar extends StatelessWidget {
  const _BookingBar({required this.price});
  final String price;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Container(
      height: 92,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border.all(color: AppColors.outline.withValues(alpha: .25)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  price,
                  style: AppStyles.bold20.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  'per hour',
                  style: AppStyles.regular12.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 198,
            height: 48,
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.background,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: Text(
                'Book Now',
                style: AppStyles.semiBold18.copyWith(
                  color: AppColors.background,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
