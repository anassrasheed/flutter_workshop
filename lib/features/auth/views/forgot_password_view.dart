import 'package:flutter/material.dart';

import '../../../core/utils/app_feedback.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_link.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../widgets/auth_layout.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  void _sendResetLink() {
    if (!_formKey.currentState!.validate()) return;
    AppFeedback.show(context, 'Reset link sent to your email');
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Reset Password',
      subtitle: 'Enter the email address associated\nwith your account',
      children: [
        Form(
          key: _formKey,
          child: AppTextField(
            controller: _emailController,
            label: 'Your email',
            hint: 'johndoe@mail.com',
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            validator: Validators.email,
            onSubmitted: (_) => _sendResetLink(),
          ),
        ),
        const SizedBox(height: 44),
        AppButton(label: 'Continue', onPressed: _sendResetLink),
        const SizedBox(height: 24),
        Center(
          child: AppLink(
            label: 'Back to Sign In',
            onTap: () => Navigator.of(context).pop(),
          ),
        ),
      ],
    );
  }
}
