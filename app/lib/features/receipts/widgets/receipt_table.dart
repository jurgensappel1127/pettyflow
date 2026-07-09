import 'package:flutter/material.dart';

import '../../../models/receipt.dart';

class ReceiptTable extends StatelessWidget {
  final List<Receipt> receipts;

  const ReceiptTable({
    super.key,
    required this.receipts,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columns: const [

            DataColumn(label: Text("Receipt")),

            DataColumn(label: Text("Supplier")),

            DataColumn(label: Text("Date")),

            DataColumn(label: Text("Amount")),

            DataColumn(label: Text("Status")),

          ],

          rows: receipts.map((receipt) {

            return DataRow(

              cells: [

                DataCell(Text(receipt.receiptNumber)),

                DataCell(Text(receipt.supplier)),

                DataCell(
                  Text(
                    "${receipt.date.day}/${receipt.date.month}/${receipt.date.year}",
                  ),
                ),

                DataCell(
                  Text("R${receipt.amount.toStringAsFixed(2)}"),
                ),

                DataCell(Text(receipt.status)),

              ],

            );

          }).toList(),
        ),
      ),
    );
  }
}