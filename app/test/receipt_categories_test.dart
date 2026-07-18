import 'package:app/data/database/app_database.dart';
import 'package:app/data/database/receipt_database.dart';
import 'package:app/data/database/tables/receipts.dart';
import 'package:app/data/repositories/receipt_repository.dart';
import 'package:app/features/receipts/dialogs/add_receipt_dialog.dart';
import 'package:app/features/receipts/dialogs/edit_receipt_dialog.dart';
import 'package:app/features/receipts/widgets/receipt_table.dart';
import 'package:app/features/receipts/widgets/receipt_toolbar.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Receipt receipt({String category = ReceiptCategories.fuel}) => Receipt(
  id: 1,
  receiptNumber: 'RC-0001',
  supplier: 'Fuel Stop',
  amount: 100,
  date: DateTime(2026),
  status: 'Pending',
  category: category,
  description: 'Diesel',
  photoPath: null,
  createdAt: DateTime(2026),
);

void main() {
  test('fixed MVP categories remain stable', () {
    expect(ReceiptCategories.values, const [
      'Fuel',
      'Accommodation',
      'Meals',
      'Tools & Equipment',
      'Materials',
      'Transport',
      'Office Supplies',
      'Other',
    ]);
  });

  test('schema migration assigns Other to existing receipts', () async {
    final database = AppDatabase.forTesting(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute('''
            CREATE TABLE receipts (
              id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              receipt_number TEXT NOT NULL,
              supplier TEXT NOT NULL,
              amount REAL NOT NULL,
              date INTEGER NOT NULL,
              status TEXT NOT NULL,
              description TEXT NOT NULL DEFAULT '',
              photo_path TEXT NULL,
              created_at INTEGER NOT NULL
            )
          ''');
          raw.execute('''
            INSERT INTO receipts
              (receipt_number, supplier, amount, date, status, description, created_at)
            VALUES ('RC-0001', 'Legacy', 10, 0, 'Pending', '', 0)
          ''');
          raw.userVersion = 1;
        },
      ),
    );
    addTearDown(database.close);

    final rows = await database.select(database.receipts).get();

    expect(rows.single.category, ReceiptCategories.other);
  });

  test(
    'repository persists a required category and keeps photo path',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      final repository = ReceiptRepository(ReceiptDatabase(database));

      await repository.addReceipt(
        receiptNumber: 'RC-0001',
        supplier: 'Fuel Stop',
        amount: 100,
        date: DateTime(2026),
        status: 'Pending',
        category: ReceiptCategories.fuel,
        description: 'Diesel',
        photoPath: 'receipt.jpg',
      );

      final saved = (await repository.getReceipts()).single;
      expect(saved.category, ReceiptCategories.fuel);
      expect(saved.photoPath, 'receipt.jpg');
    },
  );

  test('category filtering combines with unchanged text search', () {
    final value = receipt();

    expect(
      receiptMatchesFilters(value, search: 'fuel', category: 'Fuel'),
      isTrue,
    );
    expect(
      receiptMatchesFilters(value, search: 'diesel', category: 'Meals'),
      isFalse,
    );
    expect(
      receiptMatchesFilters(value, search: 'pending', category: null),
      isTrue,
    );
  });

  testWidgets('add, edit, and toolbar expose fixed category controls', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: Scaffold(body: AddReceiptDialog())),
      ),
    );
    expect(find.text('Category'), findsOneWidget);
    expect(find.text('Other'), findsOneWidget);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(body: EditReceiptDialog(receipt: receipt())),
        ),
      ),
    );
    expect(find.text('Category'), findsOneWidget);
    expect(find.text('Fuel'), findsOneWidget);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(body: ReceiptToolbar(onAdd: () {})),
        ),
      ),
    );
    expect(find.text('All Categories'), findsOneWidget);
  });
}
