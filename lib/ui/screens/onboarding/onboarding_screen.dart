import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:yalla_nel3ab/models/onboarding_dm.dart';
import 'package:yalla_nel3ab/services/shared_prefs_service.dart';
import 'package:yalla_nel3ab/ui/utils/app_assets.dart';
import 'package:yalla_nel3ab/ui/utils/app_colors.dart';
import 'package:yalla_nel3ab/ui/utils/app_routes.dart';
import 'package:yalla_nel3ab/ui/utils/app_styles.dart';
import 'package:yalla_nel3ab/ui/widgets/svg_asset.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_button.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_header.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_scaffold.dart';
import 'package:yalla_nel3ab/ui/widgets/yalla_sec_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;
  final List<OnboardingDm> _onboardingList = [
    OnboardingDm(
      title: 'Find a field near you',
      description: 'Football, basketball, padel and more. Browse by sport, area, price and rating.',
      imagePath: AppImages.onboardingPage1,
    ),
    OnboardingDm(
      title: 'Book in seconds',
      description: 'Pick a day and time slot, send a request and get the owner\'s confirmation.',
      imagePath: AppImages.onboardingPage2,
    ),
    OnboardingDm(
      title: 'Own a field? List it',
      description:
          'Add your field, manage availability and accept booking requests.',
      imagePath: AppImages.onboardingPage3,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return YallaScaffold(
      body: Column(
        children: [
          const SizedBox(height: 16),
          buildHeader(),
          const SizedBox(height: 24),
          buildPageView(),
          const SizedBox(height: 18),
          buildIndicator(),
          const SizedBox(height: 24),
          YallaButton(
            onPressed: next,
            text: Text(
              _page == _onboardingList.length - 1 ? 'Get started' : 'Next',
              style: AppStyles.medium20.copyWith(color: AppColors.onPrimary),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> next() async {
    if (_page == _onboardingList.length - 1) {
      final navigator = Navigator.of(context);
      await SharedPrefsService.setFirstTimeCompleted();
      if (!mounted) return;
      navigator.pushReplacement(AppRoutes.authGate());
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
    );
  }

  YallaHeader buildHeader() {
    return YallaHeader(
      leading: _page == 0
          ? null
          : YallaSecButton(
              onTap: () => _controller.previousPage(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOut,
              ),
              child: SvgAsset(asset: AppIcons.arrowLeft),
            ),
      action: _page == _onboardingList.length - 1
          ? null
          : YallaSecButton(
              horizontalPadding: 16,
              verticalPadding: 6,
              onTap: () => _controller.animateToPage(
                _onboardingList.length - 1,
                curve: Curves.easeOut,
                duration: const Duration(milliseconds: 280),
              ),
              child: Text(
                "Skip",
                style: AppStyles.semiBold14.copyWith(color: AppColors.primary),
              ),
            ),
    );
  }

  Expanded buildPageView() {
    return Expanded(
      child: PageView.builder(
        controller: _controller,
        itemCount: _onboardingList.length,
        onPageChanged: (value) => setState(() => _page = value),
        itemBuilder: (context, index) =>
            onboardingPage(content: _onboardingList[index]),
      ),
    );
  }

  Widget onboardingPage({required OnboardingDm content}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              Image.asset(
                content.imagePath,
                width: double.infinity,
                fit: BoxFit.fitWidth,
              ),
              const SizedBox(height: 16),
              Text(
                content.title,
                style: AppStyles.bold26.copyWith(color: AppColors.textPrimary),
              ),
              const SizedBox(height: 8),
              Text(
                content.description,
                textAlign: TextAlign.center,
                style: AppStyles.regular15.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  AnimatedSmoothIndicator buildIndicator() {
    return AnimatedSmoothIndicator(
      activeIndex: _page,
      count: _onboardingList.length,
      onDotClicked: (index) {
        _controller.animateToPage(
          index,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeInOut,
        );
      },
      effect: ExpandingDotsEffect(
        dotWidth: 8,
        dotHeight: 8,
        activeDotColor: AppColors.primary,
        dotColor: AppColors.surfaceLight,
      ),
    );
  }
}
