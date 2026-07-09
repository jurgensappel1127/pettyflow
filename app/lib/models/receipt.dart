class Receipt {
  final String id;
  final String receiptNumber;
  final String supplier;
  final double amount;
  final DateTime date;
  final String status;

  const Receipt({
    required this.id,
    required this.receiptNumber,
    required this.supplier,
    required this.amount,
    required this.date,
    required this.status,
  });
}