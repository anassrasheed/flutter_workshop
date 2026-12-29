import 'package:flutter/material.dart';
import 'package:flutter_workshop/core/theme/app_colors.dart';

enum AppButtonVarient { primary, outlined }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.varient = AppButtonVarient.primary,
    this.leading,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVarient varient;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final isPrimary = varient == AppButtonVarient.primary;
    return Opacity(
      opacity: onPressed == null ? 0.5 : 1,
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: 56,
        child: Material(
          color: isPrimary ? AppColors.accent : AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isPrimary
                ? BorderSide.none
                : BorderSide(color: AppColors.borderColor),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (leading != null) ...[leading!, SizedBox(width: 12)],
                Flexible(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 16,
                      height: 24 / 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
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
