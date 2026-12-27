import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_text_styles.dart';
import 'app_icon.dart';

class NumericKeypad extends StatelessWidget {
  const NumericKeypad({
    super.key,
    required this.onKey,
    required this.onBackspace,
  });

  final ValueChanged<String> onKey;
  final VoidCallback onBackspace;

  static const _rows = [
    ['1', '2', '3'],
    ['4', '5', '6'],
    ['7', '8', '9'],
    ['*', '0', null],
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var r = 0; r < _rows.length; r++) ...[
          if (r > 0) const SizedBox(height: 8),
          Row(
            children: [
              for (var c = 0; c < 3; c++) ...[
                if (c > 0) const SizedBox(width: 8),
                Expanded(child: _buildKey(_rows[r][c])),
              ],
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildKey(String? key) {
    return Semantics(
      button: true,
      label: key ?? 'Backspace',
      child: SizedBox(
        height: AppDimens.controlHeight,
        child: Material(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimens.radius),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: key == null ? onBackspace : () => onKey(key),
            child: Center(
              child: key == null
                  ? const AppIcon(
                      AppIcons.backspace,
                      color: AppColors.textPrimary,
                    )
                  : Text(
                      key,
                      style: AppTextStyles.heading.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
