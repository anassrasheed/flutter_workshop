import 'package:flutter/material.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../widgets/auth_layout.dart';
import '../widgets/social_auth_section.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _signUp() {
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).pushNamed(AppRoutes.phoneNumber);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      leading: AuthLeading.close,
      title: 'Welcome to QPay',
      subtitle:
          'Create a commitment-free profile to\nexplore financial products',
      footer: SocialAuthSection(
        label: 'Or sign up with',
        onSelected: (_) => Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.home, (_) => false),
      ),
      children: [
        Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                controller: _nameController,
                label: 'Full name',
                hint: 'John Doe',
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                validator: (v) => Validators.required(v, 'Full name'),
              ),
              const SizedBox(height: 20),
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
                onSubmitted: (_) => _signUp(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        AppButton(label: 'Sign Up', onPressed: _signUp),
      ],
    );
  }
}
