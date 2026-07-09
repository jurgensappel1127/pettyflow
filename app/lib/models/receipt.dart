class Receipt {
  final String id;
  final String receiptNumber;
  final String supplier;
  final double amount;
  final double vat;
  final DateTime date;
  final String category;
  final String status;
  final String uploadedBy;

  const Receipt({
    required this.id,
    required this.receiptNumber,
    required this.supplier,
    required this.amount,
    required this.vat,
    required this.date,
    required this.category,
    required this.status,
    required this.uploadedBy,
  });
}