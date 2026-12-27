import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_icon.dart';
import '../models/nav_item.dart';

class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    required this.onScan,
  });

  final List<NavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final VoidCallback onScan;

  @override
  Widget build(BuildContext context) {
    final middle = items.length ~/ 2;

    return Container(
      color: AppColors.white,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 12, 10, 6),
          child: Row(
            children: [
              for (var i = 0; i < middle; i++) _buildItem(i),
              Expanded(
                child: Center(
                  heightFactor: 1,
                  child: Semantics(
                    button: true,
                    label: 'Scan',
                    child: Material(
                      color: AppColors.accent,
                      shape: const CircleBorder(),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: onScan,
                        child: const SizedBox.square(
                          dimension: 48,
                          child: Center(
                            child: AppIcon(
                              AppIcons.scan,
                              size: 22,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              for (var i = middle; i < items.length; i++) _buildItem(i),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItem(int index) {
    final item = items[index];
    final color = index == selectedIndex
        ? AppColors.textPrimary
        : AppColors.textHint;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onSelected(index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppIcon(item.icon, color: color),
            const SizedBox(height: 6),
            Text(
              item.label,
              maxLines: 1,
              style: AppTextStyles.caption.copyWith(
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
