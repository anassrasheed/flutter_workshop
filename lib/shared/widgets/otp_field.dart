import 'package:flutter/widgets.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_text_styles.dart';

class OtpField extends StatelessWidget {
  const OtpField({super.key, required this.value, required this.length});

  final String value;
  final int length;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < length; i++) ...[
          if (i > 0) const SizedBox(width: 16),
          Expanded(child: _buildCell(i)),
        ],
      ],
    );
  }

  Widget _buildCell(int index) {
    final isActive = index == value.length;
    final digit = index < value.length ? value[index] : '';

    return Container(
      height: AppDimens.controlHeight,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isActive ? AppColors.white : AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radius),
        border: Border.all(
          color: isActive ? AppColors.textPrimary : AppColors.surface,
        ),
      ),
      child: isActive
          ? Container(width: 1.5, height: 20, color: AppColors.textPrimary)
          : Text(
              digit,
              style: AppTextStyles.heading.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
    );
  }
}
