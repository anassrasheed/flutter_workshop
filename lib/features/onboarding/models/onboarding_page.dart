enum OnboardingArtwork { balance, cards }

class OnboardingPage {
  const OnboardingPage({
    required this.title,
    required this.description,
    required this.artwork,
  });

  final String title;
  final String description;
  final OnboardingArtwork artwork;
}
