import 'package:drift/drift.dart';

import '../../core/services/image_service.dart';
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
    required String category,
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
        category: Value(category),
        description: Value(description),
        photoPath: Value(photoPath),
      ),
    );
  }

  Future<void> updateReceipt(Receipt receipt) async {
    final previousReceipt = await receiptDatabase.getReceipt(receipt.id);
    final updated = await receiptDatabase.updateReceipt(receipt);

    if (updated && previousReceipt?.photoPath != receipt.photoPath) {
      await ImageService.deleteImage(previousReceipt?.photoPath);
    }
  }

  Future<void> deleteReceipt(int id) async {
    final receipt = await receiptDatabase.getReceipt(id);
    final deletedRows = await receiptDatabase.deleteReceipt(id);

    if (deletedRows > 0) {
      await ImageService.deleteImage(receipt?.photoPath);
    }
  }
}
