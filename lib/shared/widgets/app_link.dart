import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class AppLink extends StatelessWidget {
  const AppLink({
    super.key,
    required this.label,
    required this.onTap,
    this.style,
  });

  final String label;
  final VoidCallback onTap;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: (style ?? AppTextStyles.button).copyWith(
          color: AppColors.primary,
        ),
      ),
    );
  }
}
