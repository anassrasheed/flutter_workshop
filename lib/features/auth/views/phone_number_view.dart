import 'package:flutter/material.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/utils/app_feedback.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/numeric_keypad.dart';
import '../models/auth_data.dart';
import '../widgets/auth_layout.dart';
import '../widgets/country_code_box.dart';

class PhoneNumberView extends StatefulWidget {
  const PhoneNumberView({super.key});

  @override
  State<PhoneNumberView> createState() => _PhoneNumberViewState();
}

class _PhoneNumberViewState extends State<PhoneNumberView> {
  final _phoneController = TextEditingController();

  void _addDigit(String key) {
    final phone = _phoneController.text;
    if (key == '*' || phone.length >= AuthData.maxPhoneLength) return;
    _updatePhone(phone + key);
  }

  void _removeDigit() {
    final phone = _phoneController.text;
    if (phone.isEmpty) return;
    _updatePhone(phone.substring(0, phone.length - 1));
  }

  void _updatePhone(String value) {
    setState(() {
      _phoneController.value = TextEditingValue(
        text: value,
        selection: TextSelection.collapsed(offset: value.length),
      );
    });
  }

  void _sendCode() {
    final phone = _phoneController.text;
    if (phone.length < AuthData.minPhoneLength) {
      AppFeedback.show(context, 'Enter a valid phone number');
      return;
    }
    Navigator.of(
      context,
    ).pushNamed(AppRoutes.verificationCode, arguments: phone);
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      leading: AuthLeading.close,
      title: 'Verify your phone\nnumber with a code',
      subtitle: 'We will send you confirmation code',
      footer: Column(
        children: [
          AppButton(label: 'Send Code', onPressed: _sendCode),
          const SizedBox(height: 20),
          NumericKeypad(onKey: _addDigit, onBackspace: _removeDigit),
        ],
      ),
      children: [
        const AppFieldLabel('Phone number'),
        const SizedBox(height: 12),
        Row(
          children: [
            const CountryCodeBox(code: AuthData.countryCode),
            const SizedBox(width: 12),
            Expanded(
              child: AppTextField(controller: _phoneController, readOnly: true),
            ),
          ],
        ),
      ],
    );
  }
}
