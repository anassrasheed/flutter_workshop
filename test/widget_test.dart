import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_workshop/app.dart';
import 'package:flutter_workshop/core/routes/app_router.dart';
import 'package:flutter_workshop/core/routes/app_routes.dart';
import 'package:flutter_workshop/core/theme/app_theme.dart';
import 'package:flutter_workshop/core/utils/currency_formatter.dart';

void main() {
  setUpAll(() async {
    final loader = FontLoader('AlbertSans');
    for (final weight in [400, 500, 600, 700]) {
      loader.addFont(rootBundle.load('assets/fonts/AlbertSans-$weight.ttf'));
    }
    await loader.load();
  });

  test('formats currency', () {
    expect(CurrencyFormatter.format(12765), r'$12,765.00');
    expect(CurrencyFormatter.format(-250), r'-$250.00');
  });

  testWidgets('renders every screen on a small device', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    for (final route in [
      AppRoutes.onboarding,
      AppRoutes.login,
      AppRoutes.signUp,
      AppRoutes.phoneNumber,
      AppRoutes.verificationCode,
      AppRoutes.forgotPassword,
      AppRoutes.home,
    ]) {
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey(route),
          theme: AppTheme.light,
          onGenerateRoute: AppRouter.onGenerateRoute,
          onGenerateInitialRoutes: (_) => [
            AppRouter.onGenerateRoute(RouteSettings(name: route)),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: route);
    }
  });

  testWidgets('navigates from splash to home', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const QPayApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('The Modern Way\nYour Money'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Pay Your Way\nWorldwide'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    await tester.tap(find.text('Sign In'));
    await tester.pump();
    expect(find.text('Email is required'), findsOneWidget);

    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Jennifer Lopez');
    await tester.enterText(fields.at(1), 'jennifer@mail.com');
    await tester.enterText(fields.at(2), 'secret123');
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    for (final digit in '897612341'.split('')) {
      await tester.tap(find.text(digit).last);
      await tester.pump();
    }
    await tester.tap(find.text('Send Code'));
    await tester.pumpAndSettle();

    expect(find.textContaining('*********341'), findsOneWidget);
    for (var i = 0; i < 4; i++) {
      await tester.tap(find.text('5').last);
      await tester.pump();
    }
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(find.text(r'$12,765.00'), findsOneWidget);
    await tester.tap(find.text('Total Balance'));
    await tester.pump();
    expect(find.text(r'$12,765.00'), findsNothing);
  });
}
