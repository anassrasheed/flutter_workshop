abstract final class CurrencyFormatter {
  static String format(double amount, {bool showSign = false}) {
    final parts = amount.abs().toStringAsFixed(2).split('.');
    final whole = parts[0].replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => ',',
    );
    final sign = amount < 0 ? '-' : (showSign ? '+' : '');
    return '$sign\$$whole.${parts[1]}';
  }
}
