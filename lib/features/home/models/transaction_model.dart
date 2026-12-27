enum TransactionType { subscription, transferOut }

class TransactionModel {
  const TransactionModel({
    required this.title,
    required this.date,
    required this.amount,
    required this.category,
    required this.type,
  });

  final String title;
  final String date;
  final double amount;
  final String category;
  final TransactionType type;
}
