import 'onboarding_page.dart';

abstract final class OnboardingData {
  static const _description =
      'Spend, save, and grow their money all together in one place.';

  static const pages = [
    OnboardingPage(
      title: 'The Modern Way\nYour Money',
      description: _description,
      artwork: OnboardingArtwork.balance,
    ),
    OnboardingPage(
      title: 'Pay Your Way\nWorldwide',
      description: _description,
      artwork: OnboardingArtwork.cards,
    ),
  ];

  static const previewBalance = 12765.0;
}
