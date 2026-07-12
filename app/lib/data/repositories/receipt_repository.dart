import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../database/receipt_database.dart';

class ReceiptRepository {
  final ReceiptDatabase receiptDatabase;

  ReceiptRepository(this.receiptDatabase);

  Future<List<Receipt>> getReceipts() {
    return receiptDatabase.getAllReceipts();
  }

  Future<void> addReceipt({
    required String receiptNumber,
    required String supplier,
    required double amount,
    required DateTime date,
    required String status,
    required String description,
    String? photoPath,
  }) async {
    await receiptDatabase.insertReceipt(
      ReceiptsCompanion.insert(
        receiptNumber: receiptNumber,
        supplier: supplier,
        amount: amount,
        date: date,
        status: status,
        description: Value(description),
        photoPath: Value(photoPath),
      ),
    );
  }

  Future<void> updateReceipt(Receipt receipt) async {
    await receiptDatabase.updateReceipt(receipt);
  }

  Future<void> deleteReceipt(int id) async {
    await receiptDatabase.deleteReceipt(id);
  }
}