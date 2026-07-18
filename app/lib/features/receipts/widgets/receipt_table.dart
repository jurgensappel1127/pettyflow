import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/tables/rb_data_table.dart';
import '../../../data/database/app_database.dart';
import '../../../providers/receipt_provider.dart';
import '../../../providers/search_provider.dart';
import '../dialogs/edit_receipt_dialog.dart';
import 'receipt_photo_thumbnail.dart';

bool receiptMatchesFilters(
  Receipt receipt, {
  required String search,
  required String? category,
}) {
  if (category != null && receipt.category != category) return false;
  if (search.isEmpty) return true;

  return receipt.supplier.toLowerCase().contains(search) ||
      receipt.receiptNumber.toLowerCase().contains(search) ||
      receipt.description.toLowerCase().contains(search) ||
      receipt.status.toLowerCase().contains(search);
}

class ReceiptTable extends ConsumerWidget {
  const ReceiptTable({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final receiptsAsync = ref.watch(receiptProvider);
    final search = ref.watch(receiptSearchProvider).trim().toLowerCase();
    final category = ref.watch(receiptCategoryFilterProvider);

    return receiptsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),

      error: (error, stackTrace) => Center(child: Text(error.toString())),

      data: (receipts) {
        if (receipts.isEmpty && search.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(40),
              child: Text("No receipts yet.", style: TextStyle(fontSize: 18)),
            ),
          );
        }

        final filtered = receipts
            .where(
              (receipt) => receiptMatchesFilters(
                receipt,
                search: search,
                category: category,
              ),
            )
            .toList();

        if (filtered.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(40),
              child: Text("No receipts found.", style: TextStyle(fontSize: 18)),
            ),
          );
        }

        return RBDataTable(
          columns: const [
            DataColumn(label: Text("Photo")),
            DataColumn(label: Text("Supplier")),
            DataColumn(label: Text("Amount")),
            DataColumn(label: Text("Date")),
            DataColumn(label: Text("Category")),
            DataColumn(label: Text("Status")),
            DataColumn(label: Text("Actions")),
          ],
          rows: filtered.map((receipt) {
            return DataRow(
              cells: [
                DataCell(ReceiptPhotoThumbnail(photoPath: receipt.photoPath)),

                DataCell(Text(receipt.supplier)),

                DataCell(Text("R${receipt.amount.toStringAsFixed(2)}")),

                DataCell(
                  Text(
                    "${receipt.date.day}/${receipt.date.month}/${receipt.date.year}",
                  ),
                ),

                DataCell(Text(receipt.category)),

                DataCell(Text(receipt.status)),

                DataCell(
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.visibility),
                        tooltip: "View",
                        onPressed: () {},
                      ),

                      IconButton(
                        icon: const Icon(Icons.edit),
                        tooltip: "Edit",
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (_) => EditReceiptDialog(receipt: receipt),
                          );
                        },
                      ),

                      IconButton(
                        icon: const Icon(Icons.delete),
                        tooltip: "Delete",
                        onPressed: () async {
                          final delete = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text("Delete Receipt"),
                              content: Text(
                                "Delete receipt from '${receipt.supplier}'?",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text("Cancel"),
                                ),
                                FilledButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text("Delete"),
                                ),
                              ],
                            ),
                          );

                          if (delete == true) {
                            await ref
                                .read(receiptProvider.notifier)
                                .deleteReceipt(receipt.id);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        );
      },
    );
  }
}
