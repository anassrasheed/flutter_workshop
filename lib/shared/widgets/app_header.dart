import 'package:flutter/widgets.dart';

import '../../core/theme/app_text_styles.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.textAlign = TextAlign.start,
    this.subtitleStyle,
  });

  final String title;
  final String subtitle;
  final TextAlign textAlign;
  final TextStyle? subtitleStyle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: textAlign == TextAlign.center
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.heading, textAlign: textAlign),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: subtitleStyle ?? AppTextStyles.body,
          textAlign: textAlign,
        ),
      ],
    );
  }
}
