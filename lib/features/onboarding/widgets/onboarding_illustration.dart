import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/grid_background.dart';
import '../models/onboarding_page.dart';
import 'balance_preview_card.dart';

class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({super.key, required this.artwork});

  final OnboardingArtwork artwork;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: SizedBox(
        width: 295,
        height: 250,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 250,
              height: 250,
              clipBehavior: Clip.antiAlias,
              decoration: const BoxDecoration(
                color: AppColors.border,
                shape: BoxShape.circle,
              ),
              child: ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (bounds) => const RadialGradient(
                  radius: 0.6,
                  stops: [0.5, 1],
                  colors: [AppColors.white, Colors.transparent],
                ).createShader(bounds),
                child: const GridBackground(color: AppColors.grid, spacing: 31),
              ),
            ),
            switch (artwork) {
              OnboardingArtwork.balance => const BalancePreviewCard(),
              OnboardingArtwork.cards => Image.asset(
                AppImages.onboardingCards,
                width: 295,
                height: 174,
                filterQuality: FilterQuality.high,
              ),
            },
          ],
        ),
      ),
    );
  }
}
