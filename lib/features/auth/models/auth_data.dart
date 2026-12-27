import 'user_model.dart';

abstract final class AuthData {
  static const demoUser = UserModel(
    fullName: 'Jennifer Lopez',
    email: 'jenniferchristie@mail.com',
    phoneNumber: '897612341',
  );

  static const countryCode = '+65';
  static const minPhoneLength = 8;
  static const maxPhoneLength = 12;
  static const codeLength = 4;
}
