import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/tables/rb_data_table.dart';
import '../../../providers/receipt_provider.dart';

class ReceiptTable extends ConsumerWidget {
  const ReceiptTable({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final receiptsAsync = ref.watch(receiptProvider);

    return receiptsAsync.when(
      loading: () => const Center(
        child: CircularProgressIndicator(),
      ),

      error: (error, stackTrace) => Center(
        child: Text(error.toString()),
      ),

      data: (receipts) {
        return RBDataTable(
          columns: const [
            DataColumn(label: Text("Supplier")),
            DataColumn(label: Text("Amount")),
            DataColumn(label: Text("Date")),
            DataColumn(label: Text("Status")),
            DataColumn(label: Text("Actions")),
          ],

          rows: List.generate(receipts.length, (index) {
            final receipt = receipts[index];

            return DataRow(
              cells: [
                DataCell(Text(receipt.supplier)),

                DataCell(
                  Text(
                    "R${receipt.amount.toStringAsFixed(2)}",
                  ),
                ),

                DataCell(
                  Text(
                    "${receipt.date.day}/${receipt.date.month}/${receipt.date.year}",
                  ),
                ),

                DataCell(
                  Text(receipt.status),
                ),

                DataCell(
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.visibility),
                        onPressed: () {},
                      ),

                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {},
                      ),

                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () async {
                          await ref
                              .read(receiptProvider.notifier)
                              .deleteReceipt(receipt.id);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        );
      },
    );
  }
}