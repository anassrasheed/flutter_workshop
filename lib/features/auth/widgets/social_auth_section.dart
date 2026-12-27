import 'package:flutter/material.dart';

import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_icon.dart';
import '../models/social_provider.dart';

class SocialAuthSection extends StatelessWidget {
  const SocialAuthSection({
    super.key,
    required this.label,
    required this.onSelected,
  });

  final String label;
  final ValueChanged<SocialProvider> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: AppTextStyles.body),
        const SizedBox(height: 16),
        Row(
          children: [
            for (final provider in SocialProvider.values) ...[
              if (provider != SocialProvider.values.first)
                const SizedBox(width: 16),
              Expanded(
                child: AppButton(
                  label: provider.label,
                  variant: AppButtonVariant.outlined,
                  leading: AppIcon(provider.icon, size: 20),
                  onPressed: () => onSelected(provider),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
