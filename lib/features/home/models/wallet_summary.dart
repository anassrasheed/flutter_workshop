class WalletSummary {
  const WalletSummary({
    required this.userName,
    required this.greeting,
    required this.balance,
    required this.hasNotifications,
  });

  final String userName;
  final String greeting;
  final double balance;
  final bool hasNotifications;
}
