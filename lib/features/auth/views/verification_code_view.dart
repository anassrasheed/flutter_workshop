import 'package:flutter/material.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/utils/app_feedback.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_link.dart';
import '../../../shared/widgets/numeric_keypad.dart';
import '../../../shared/widgets/otp_field.dart';
import '../models/auth_data.dart';
import '../widgets/auth_layout.dart';

class VerificationCodeView extends StatefulWidget {
  const VerificationCodeView({super.key, required this.phoneNumber});

  final String phoneNumber;

  @override
  State<VerificationCodeView> createState() => _VerificationCodeViewState();
}

class _VerificationCodeViewState extends State<VerificationCodeView> {
  String _code = '';

  String get _maskedPhone {
    final phone = widget.phoneNumber.isEmpty
        ? AuthData.demoUser.phoneNumber
        : widget.phoneNumber;
    final visible = phone.length > 3
        ? phone.substring(phone.length - 3)
        : phone;
    return '${'*' * 9}$visible';
  }

  void _addDigit(String key) {
    if (key == '*' || _code.length == AuthData.codeLength) return;
    setState(() => _code += key);
  }

  void _removeDigit() {
    if (_code.isEmpty) return;
    setState(() => _code = _code.substring(0, _code.length - 1));
  }

  void _resend() {
    setState(() => _code = '');
    AppFeedback.show(context, 'A new code has been sent');
  }

  void _verify() {
    if (_code.length < AuthData.codeLength) {
      AppFeedback.show(context, 'Enter the 4-digit code');
      return;
    }
    Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      leading: AuthLeading.close,
      title: 'Verify your Code',
      subtitle: 'Enter the security code we sent to\n$_maskedPhone',
      footer: Column(
        children: [
          AppButton(label: 'Done', onPressed: _verify),
          const SizedBox(height: 20),
          NumericKeypad(onKey: _addDigit, onBackspace: _removeDigit),
        ],
      ),
      children: [
        OtpField(value: _code, length: AuthData.codeLength),
        const SizedBox(height: 36),
        Center(
          child: AppLink(label: "Didn't receive a code?", onTap: _resend),
        ),
      ],
    );
  }
}
