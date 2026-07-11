import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database/app_database.dart';
import '../data/database/receipt_database.dart';
import '../data/repositories/receipt_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

final receiptDatabaseProvider = Provider<ReceiptDatabase>((ref) {
  return ReceiptDatabase(
    ref.read(appDatabaseProvider),
  );
});

final receiptRepositoryProvider = Provider<ReceiptRepository>((ref) {
  return ReceiptRepository(
    ref.read(receiptDatabaseProvider),
  );
});