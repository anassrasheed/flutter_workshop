import 'package:flutter/material.dart';
import 'package:flutter_workshop/core/theme/app_colors.dart';
import 'package:flutter_workshop/shared/widgets/app_logo.dart';
import 'package:flutter_workshop/shared/widgets/app_text_field.dart';

import '../../../shared/widgets/app_close_button.dart';

enum AuthLeading { logo, close }

class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    required this.title,
    required this.subTitle,
    required this.children,
    this.leading = AuthLeading.logo,
    this.footer,
    this.headerSpacing = 24,
  });

  final String title;
  final String subTitle;
  final List<Widget> children;
  final AuthLeading leading;
  final Widget? footer;
  final double headerSpacing;

  @override
  Widget build(BuildContext context) {
    final isLogo = leading == AuthLeading.logo;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, isLogo ? 24 : 12, 24, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              isLogo ? AppLogo() : AppCloseButton(),
              SizedBox(height: 30),
              Text(
                title,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 8),
              Text(
                subTitle,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 24),
              ...children,
              if (footer != null) ...[
                Spacer(), // fill the remaining empty space
                footer!,
                SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
