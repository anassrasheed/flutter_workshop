import 'package:flutter/widgets.dart';

import '../../core/theme/app_colors.dart';

class PageIndicator extends StatelessWidget {
  const PageIndicator({super.key, required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          Container(
            width: 9,
            height: 9,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: i == current ? AppColors.primary : AppColors.white,
              border: Border.all(
                color: i == current ? AppColors.primary : AppColors.textPrimary,
              ),
            ),
          ),
      ],
    );
  }
}
