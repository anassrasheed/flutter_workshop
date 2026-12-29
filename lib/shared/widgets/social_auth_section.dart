import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_workshop/core/contstants/app_assets.dart';
import 'package:flutter_workshop/core/theme/app_colors.dart';
import 'package:flutter_workshop/shared/widgets/AppButton.dart';

enum SocialProvider {
  apple('Apple', AppIcons.apple),
  google('Google', AppIcons.google);

  const SocialProvider(this.label, this.icon);

  final String label;
  final String icon;
}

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
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            height: 26 / 15,
            fontWeight: FontWeight.w400,
            color: AppColors.textSecondary,
          ),
        ),
        SizedBox(height: 16),
        Row(
          children: [
            for (final provider in SocialProvider.values) ...[
              if (provider != SocialProvider.values.first) SizedBox(width: 16),
              Expanded(
                child: AppButton(
                  label: provider.label,
                  varient: AppButtonVarient.outlined,
                  leading: SvgPicture.asset(
                    provider.icon,
                    width: 20,
                    height: 20,
                  ),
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
