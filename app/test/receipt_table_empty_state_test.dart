import 'dart:async';

import 'package:app/data/database/app_database.dart';
import 'package:app/features/receipts/widgets/receipt_table.dart';
import 'package:app/providers/receipt_provider.dart';
import 'package:app/providers/search_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestReceiptNotifier extends ReceiptNotifier {
  _TestReceiptNotifier(this.initialState);

  final AsyncValue<List<Receipt>> initialState;

  @override
  Future<List<Receipt>> build() {
    return initialState.when(
      data: (receipts) => Future.value(receipts),
      loading: () => Completer<List<Receipt>>().future,
      error: (error, stackTrace) => Future.error(error, stackTrace),
    );
  }
}

Receipt _receipt() => Receipt(
  id: 1,
  receiptNumber: 'RC-0001',
  supplier: 'Fuel Stop',
  amount: 100,
  date: DateTime(2026),
  status: 'Pending',
  category: 'Fuel',
  description: 'Diesel',
  photoPath: null,
  createdAt: DateTime(2026),
);

Future<void> _pumpTable(
  WidgetTester tester, {
  required AsyncValue<List<Receipt>> state,
  String search = '',
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        receiptProvider.overrideWith(() => _TestReceiptNotifier(state)),
        receiptSearchProvider.overrideWith((ref) => search),
      ],
      child: const MaterialApp(home: Scaffold(body: ReceiptTable())),
    ),
  );
  await tester.pump();
}

void main() {
  testWidgets('shows the initial empty state', (tester) async {
    await _pumpTable(tester, state: const AsyncData<List<Receipt>>([]));

    expect(find.text('No receipts yet.'), findsOneWidget);
    expect(find.text('No receipts found.'), findsNothing);
  });

  testWidgets('shows filtered no-results for a non-empty dataset', (
    tester,
  ) async {
    await _pumpTable(tester, state: AsyncData([_receipt()]), search: 'missing');

    expect(find.text('No receipts found.'), findsOneWidget);
    expect(find.text('No receipts yet.'), findsNothing);
  });

  testWidgets('shows loading state', (tester) async {
    await _pumpTable(tester, state: const AsyncLoading<List<Receipt>>());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows error state', (tester) async {
    await _pumpTable(
      tester,
      state: AsyncError<List<Receipt>>(
        Exception('load failed'),
        StackTrace.current,
      ),
    );

    expect(find.textContaining('load failed'), findsOneWidget);
  });

  testWidgets('shows a non-empty receipt table', (tester) async {
    await _pumpTable(tester, state: AsyncData([_receipt()]));

    expect(find.text('Fuel Stop'), findsOneWidget);
    expect(find.text('No receipts yet.'), findsNothing);
    expect(find.text('No receipts found.'), findsNothing);
  });
}
