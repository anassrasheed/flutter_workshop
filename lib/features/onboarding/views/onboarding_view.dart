import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_header.dart';
import '../../../shared/widgets/page_indicator.dart';
import '../models/onboarding_data.dart';
import '../widgets/onboarding_illustration.dart';
import '../widgets/skip_button.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final _pageController = PageController();
  final _pages = OnboardingData.pages;
  int _currentIndex = 0;

  void _goToLogin() {
    Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  void _next() {
    if (_currentIndex == _pages.length - 1) {
      _goToLogin();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final page = _pages[_currentIndex];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.surfaceMuted,
        body: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: AppDimens.screenPadding,
                  top: 16,
                ),
                child: SkipButton(onTap: _goToLogin),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: (index) {
                    setState(() => _currentIndex = index);
                  },
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.fromLTRB(40, 24, 40, 40),
                    child: Center(
                      child: OnboardingIllustration(
                        artwork: _pages[index].artwork,
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                padding: const EdgeInsets.fromLTRB(24, 52, 24, 24),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(AppDimens.cardRadius),
                ),
                child: Column(
                  children: [
                    AppHeader(
                      title: page.title,
                      subtitle: page.description,
                      textAlign: TextAlign.center,
                      subtitleStyle: AppTextStyles.small.copyWith(
                        color: AppColors.textSecondary,
                        height: 22 / 13,
                      ),
                    ),
                    const SizedBox(height: 26),
                    PageIndicator(count: _pages.length, current: _currentIndex),
                    const SizedBox(height: 48),
                    AppButton(label: 'Get Started', onPressed: _next),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
