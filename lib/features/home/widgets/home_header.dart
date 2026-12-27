import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_icon.dart';
import '../models/quick_action.dart';
import '../models/wallet_summary.dart';
import 'notification_button.dart';
import 'quick_actions_bar.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.summary,
    required this.balanceText,
    required this.isBalanceVisible,
    required this.onToggleBalance,
    required this.actions,
    required this.onAction,
    required this.onNotifications,
  });

  final WalletSummary summary;
  final String balanceText;
  final bool isBalanceVisible;
  final VoidCallback onToggleBalance;
  final List<QuickAction> actions;
  final ValueChanged<QuickAction> onAction;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;

    return Container(
      color: AppColors.primary,
      padding: EdgeInsets.fromLTRB(
        AppDimens.screenPadding,
        topInset + 10,
        AppDimens.screenPadding,
        24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      summary.greeting,
                      style: AppTextStyles.small.copyWith(
                        fontSize: 14,
                        color: AppColors.onPrimaryMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${summary.userName} 👋',
                      style: AppTextStyles.bodyStrong.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              NotificationButton(
                hasBadge: summary.hasNotifications,
                onTap: onNotifications,
              ),
            ],
          ),
          const SizedBox(height: 26),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onToggleBalance,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Total Balance',
                  style: AppTextStyles.small.copyWith(
                    color: AppColors.onPrimaryMuted,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(width: 8),
                AppIcon(
                  isBalanceVisible ? AppIcons.eye : AppIcons.eyeOff,
                  size: 16,
                  color: AppColors.onPrimaryMuted,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              balanceText,
              style: AppTextStyles.heading.copyWith(
                fontSize: 40,
                height: 48 / 40,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
              ),
            ),
          ),
          const SizedBox(height: 18),
          QuickActionsBar(actions: actions, onAction: onAction),
        ],
      ),
    );
  }
}
