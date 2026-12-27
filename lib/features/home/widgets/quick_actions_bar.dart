import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_icon.dart';
import '../models/quick_action.dart';

class QuickActionsBar extends StatelessWidget {
  const QuickActionsBar({
    super.key,
    required this.actions,
    required this.onAction,
  });

  final List<QuickAction> actions;
  final ValueChanged<QuickAction> onAction;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.onPrimarySurface,
      borderRadius: BorderRadius.circular(AppDimens.radius),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          for (var i = 0; i < actions.length; i++) ...[
            if (i > 0)
              Container(
                width: 1,
                height: 40,
                color: AppColors.onPrimaryDivider,
              ),
            Expanded(child: _buildAction(actions[i])),
          ],
        ],
      ),
    );
  }

  Widget _buildAction(QuickAction action) {
    return InkWell(
      onTap: () => onAction(action),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 16, 8, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 20,
              height: 20,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(6),
              ),
              child: AppIcon(
                action.icon,
                size: 13,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              action.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.small.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
