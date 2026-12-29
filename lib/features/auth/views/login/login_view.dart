import 'package:flutter/material.dart';
import 'package:flutter_workshop/core/theme/app_colors.dart';
import 'package:flutter_workshop/features/auth/widgets/auth_layout.dart';
import 'package:flutter_workshop/features/home/views/home_view.dart';
import 'package:flutter_workshop/shared/widgets/AppButton.dart';
import 'package:flutter_workshop/shared/widgets/app_text_field.dart';
import 'package:flutter_workshop/shared/widgets/social_auth_section.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Welcome Back',
      subTitle: 'Sign in to your account',
      leading: AuthLeading.logo,
      footer: SocialAuthSection(
        label: 'Or sign in with',
        onSelected: (_) {
          _navigateToHomeScreen(context);
        },
      ),
      children: [
        AppTextField(
          controller: _emailController,
          label: 'Your Email',
          hint: 'anas@gmail.com',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: 20),
        AppTextField(
          controller: _passwordController,
          label: 'Password',
          isPassword: true,
          textInputAction: TextInputAction.done,
        ),
        SizedBox(height: 24),
        AppButton(
          label: 'Sign in',
          onPressed: () {
            _navigateToHomeScreen(context);
          },
        ),
        SizedBox(height: 28),
        Center(
          child: InkWell(
            onTap: () {
              print('move to forgot password screen');
            },
            child: Text(
              'Forgot Password?',
              style: TextStyle(
                fontSize: 13,
                height: 20 / 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _navigateToHomeScreen(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => HomeScreen()),
      (_) => false,
    );
  }
}
