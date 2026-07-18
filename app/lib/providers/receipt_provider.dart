import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database/app_database.dart';
import 'database_provider.dart';

class ReceiptNotifier extends AsyncNotifier<List<Receipt>> {
  @override
  Future<List<Receipt>> build() async {
    final repository = ref.read(receiptRepositoryProvider);
    return repository.getReceipts();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();

    final repository = ref.read(receiptRepositoryProvider);

    state = AsyncData(await repository.getReceipts());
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
    final repository = ref.read(receiptRepositoryProvider);

    await repository.addReceipt(
      receiptNumber: receiptNumber,
      supplier: supplier,
      amount: amount,
      date: date,
      status: status,
      category: category,
      description: description,
      photoPath: photoPath,
    );

    await refresh();
  }

  Future<void> updateReceipt(Receipt receipt) async {
    final repository = ref.read(receiptRepositoryProvider);

    await repository.updateReceipt(receipt);

    await refresh();
  }

  Future<void> deleteReceipt(int id) async {
    final repository = ref.read(receiptRepositoryProvider);

    await repository.deleteReceipt(id);

    await refresh();
  }
}

final receiptProvider = AsyncNotifierProvider<ReceiptNotifier, List<Receipt>>(
  ReceiptNotifier.new,
);
