import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_text_styles.dart';

enum AppButtonVariant { primary, outlined }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.leading,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final isPrimary = variant == AppButtonVariant.primary;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppDimens.radius),
      side: isPrimary
          ? BorderSide.none
          : const BorderSide(color: AppColors.border),
    );

    return Opacity(
      opacity: onPressed == null ? 0.5 : 1,
      child: SizedBox(
        width: double.infinity,
        height: AppDimens.controlHeight,
        child: Material(
          color: isPrimary ? AppColors.accent : AppColors.white,
          shape: shape,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (leading != null) ...[leading!, const SizedBox(width: 12)],
                Flexible(
                  child: Text(
                    label,
                    style: AppTextStyles.button,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
