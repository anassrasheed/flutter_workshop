import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_dimens.dart';
import '../../../shared/widgets/app_close_button.dart';
import '../../../shared/widgets/app_header.dart';
import '../../../shared/widgets/app_logo.dart';

enum AuthLeading { logo, close }

class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
    this.leading = AuthLeading.logo,
    this.footer,
    this.headerSpacing = 24,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;
  final AuthLeading leading;
  final Widget? footer;
  final double headerSpacing;

  @override
  Widget build(BuildContext context) {
    final isLogo = leading == AuthLeading.logo;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppDimens.screenPadding,
                      isLogo ? 24 : 12,
                      AppDimens.screenPadding,
                      16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        isLogo ? const AppLogo() : const AppCloseButton(),
                        SizedBox(height: isLogo ? 33 : 30),
                        AppHeader(title: title, subtitle: subtitle),
                        SizedBox(height: headerSpacing),
                        ...children,
                        if (footer != null) ...[
                          const Spacer(),
                          const SizedBox(height: 24),
                          footer!,
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
