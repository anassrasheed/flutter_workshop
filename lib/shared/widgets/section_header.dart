import 'package:flutter/widgets.dart';

import '../../core/theme/app_text_styles.dart';
import 'app_link.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.title),
        if (actionLabel != null && onAction != null)
          AppLink(
            label: actionLabel!,
            onTap: onAction!,
            style: AppTextStyles.small.copyWith(fontWeight: FontWeight.w600),
          ),
      ],
    );
  }
}
