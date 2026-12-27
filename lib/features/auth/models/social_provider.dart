import '../../../core/constants/app_assets.dart';

enum SocialProvider {
  apple('Apple', AppIcons.apple),
  google('Google', AppIcons.google);

  const SocialProvider(this.label, this.icon);

  final String label;
  final String icon;
}
