import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/contstants/app_assets.dart';
import '../../core/theme/app_colors.dart';

class AppCloseButton extends StatelessWidget {
  const AppCloseButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Close',
      child: Material(
        color: AppColors.surfaceMuted,
        shape: CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          child: Center(
            child: SvgPicture.asset(
              AppIcons.close,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                AppColors.textSecondary,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
