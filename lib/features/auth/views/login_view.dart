import 'package:flutter/material.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_link.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../widgets/auth_layout.dart';
import '../widgets/social_auth_section.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _goHome() {
    Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
  }

  void _signIn() {
    if (_formKey.currentState!.validate()) {
      _goHome();
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Welcome back',
      subtitle: 'Sign in to your account',
      footer: SocialAuthSection(
        label: 'Or sign in with',
        onSelected: (_) => _goHome(),
      ),
      children: [
        Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                controller: _emailController,
                label: 'Your email',
                hint: 'johndoe@mail.com',
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: Validators.email,
              ),
              const SizedBox(height: 20),
              AppTextField(
                controller: _passwordController,
                label: 'Password',
                isPassword: true,
                textInputAction: TextInputAction.done,
                validator: Validators.password,
                onSubmitted: (_) => _signIn(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        AppButton(label: 'Sign In', onPressed: _signIn),
        const SizedBox(height: 28),
        Center(
          child: AppLink(
            label: 'Forgot Password?',
            onTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.forgotPassword),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text("Don't have an account? ", style: AppTextStyles.body),
              AppLink(
                label: 'Sign up',
                onTap: () => Navigator.of(context).pushNamed(AppRoutes.signUp),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
