import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_icon.dart';
import '../models/onboarding_data.dart';

class BalancePreviewCard extends StatelessWidget {
  const BalancePreviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 295,
      child: AppCard(
        borderColor: AppColors.textPrimary,
        radius: 16,
        padding: const EdgeInsets.fromLTRB(21, 24, 21, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text('Total Balance', style: AppTextStyles.caption),
                const SizedBox(width: 8),
                const AppIcon(
                  AppIcons.eye,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              CurrencyFormatter.format(OnboardingData.previewBalance),
              style: AppTextStyles.heading.copyWith(
                fontSize: 33,
                height: 40 / 33,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),
            const FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                children: [
                  _PreviewAction(icon: AppIcons.arrowUp, label: 'Transfer'),
                  SizedBox(width: 6),
                  _PreviewAction(icon: AppIcons.arrowDown, label: 'Receive'),
                  SizedBox(width: 6),
                  _PreviewAction(icon: AppIcons.menu),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewAction extends StatelessWidget {
  const _PreviewAction({required this.icon, this.label});

  final String icon;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: EdgeInsets.only(left: 5, right: label == null ? 5 : 14),
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
            child: AppIcon(icon, size: 14, color: AppColors.textPrimary),
          ),
          if (label != null) ...[
            const SizedBox(width: 8),
            Text(
              label!,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
