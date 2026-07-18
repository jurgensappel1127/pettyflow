import 'app_database.dart';

class ReceiptDatabase {
  final AppDatabase database;

  ReceiptDatabase(this.database);

  Future<List<Receipt>> getAllReceipts() {
    return database.select(database.receipts).get();
  }

  Future<int> insertReceipt(ReceiptsCompanion receipt) {
    return database.into(database.receipts).insert(receipt);
  }

  Future<Receipt?> getReceipt(int id) {
    return (database.select(
      database.receipts,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<bool> updateReceipt(Receipt receipt) {
    return database.update(database.receipts).replace(receipt);
  }

  Future<int> deleteReceipt(int id) {
    return (database.delete(
      database.receipts,
    )..where((tbl) => tbl.id.equals(id))).go();
  }
}
