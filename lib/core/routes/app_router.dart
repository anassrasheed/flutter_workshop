import 'package:flutter/material.dart';

import '../../features/auth/views/forgot_password_view.dart';
import '../../features/auth/views/login_view.dart';
import '../../features/auth/views/phone_number_view.dart';
import '../../features/auth/views/sign_up_view.dart';
import '../../features/auth/views/verification_code_view.dart';
import '../../features/home/views/home_view.dart';
import '../../features/onboarding/views/onboarding_view.dart';
import '../../features/splash/views/splash_view.dart';
import 'app_routes.dart';

abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final Widget page = switch (settings.name) {
      AppRoutes.onboarding => const OnboardingView(),
      AppRoutes.login => const LoginView(),
      AppRoutes.signUp => const SignUpView(),
      AppRoutes.phoneNumber => const PhoneNumberView(),
      AppRoutes.verificationCode => VerificationCodeView(
        phoneNumber: settings.arguments as String? ?? '',
      ),
      AppRoutes.forgotPassword => const ForgotPasswordView(),
      AppRoutes.home => const HomeView(),
      _ => const SplashView(),
    };
    return MaterialPageRoute(builder: (_) => page, settings: settings);
  }
}
