import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/receipt.dart';

class ReceiptNotifier extends StateNotifier<List<Receipt>> {
  ReceiptNotifier()
      : super([
          Receipt(
            id: "1",
            receiptNumber: "RC-0001",
            supplier: "Builders Warehouse",
            amount: 2450,
            date: DateTime(2026, 7, 6),
            status: "Approved",
          ),
          Receipt(
            id: "2",
            receiptNumber: "RC-0002",
            supplier: "Makro",
            amount: 980,
            date: DateTime(2026, 7, 5),
            status: "Pending",
          ),
          Receipt(
            id: "3",
            receiptNumber: "RC-0003",
            supplier: "Takealot",
            amount: 620,
            date: DateTime(2026, 7, 4),
            status: "Approved",
          ),
        ]);

  void addReceipt(Receipt receipt) {
    state = [...state, receipt];
  }

  void removeReceipt(int index) {
    final updated = [...state];
    updated.removeAt(index);
    state = updated;
  }
}

final receiptProvider =
    StateNotifierProvider<ReceiptNotifier, List<Receipt>>(
  (ref) => ReceiptNotifier(),
);