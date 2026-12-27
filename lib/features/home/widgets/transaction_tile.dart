import 'package:flutter/widgets.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_icon.dart';
import '../models/transaction_model.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction});

  final TransactionModel transaction;

  @override
  Widget build(BuildContext context) {
    final (icon, background) = switch (transaction.type) {
      TransactionType.subscription => (AppIcons.figma, AppColors.primarySoft),
      TransactionType.transferOut => (AppIcons.arrowUp, AppColors.dangerSoft),
    };
    final valueStyle = AppTextStyles.small.copyWith(fontSize: 14);

    return AppCard(
      padding: const EdgeInsets.fromLTRB(11, 11, 15, 11),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: background,
              shape: BoxShape.circle,
            ),
            child: AppIcon(icon, size: 20, color: AppColors.textPrimary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: valueStyle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(transaction.date, style: AppTextStyles.caption),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                CurrencyFormatter.format(transaction.amount, showSign: true),
                style: valueStyle,
              ),
              const SizedBox(height: 6),
              Text(transaction.category, style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}
