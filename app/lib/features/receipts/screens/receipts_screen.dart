import 'package:flutter/material.dart';

import '../../../core/widgets/page_title.dart';
import '../widgets/receipt_toolbar.dart';

class ReceiptsScreen extends StatelessWidget {
  const ReceiptsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const PageTitle(
            title: "Receipts",
            subtitle: "Manage petty cash receipts",
          ),

          const SizedBox(height: 30),

          ReceiptToolbar(
            onAdd: () {
              // We'll connect the dialog next
            },
          ),

          const SizedBox(height: 30),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [

                    DataColumn(label: Text("Receipt")),

                    DataColumn(label: Text("Supplier")),

                    DataColumn(label: Text("Date")),

                    DataColumn(label: Text("Amount")),

                    DataColumn(label: Text("VAT")),

                    DataColumn(label: Text("Status")),

                    DataColumn(label: Text("Actions")),

                  ],

                  rows: [

                    _row(
                      "RC0001",
                      "Builders Warehouse",
                      "06 Jul 2026",
                      "R2 450",
                      "R319.57",
                      "Approved",
                    ),

                    _row(
                      "RC0002",
                      "Makro",
                      "05 Jul 2026",
                      "R980",
                      "R127.83",
                      "Pending",
                    ),

                    _row(
                      "RC0003",
                      "Takealot",
                      "04 Jul 2026",
                      "R620",
                      "R80.87",
                      "Approved",
                    ),

                  ],
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }

  static DataRow _row(
    String receipt,
    String supplier,
    String date,
    String amount,
    String vat,
    String status,
  ) {
    return DataRow(
      cells: [

        DataCell(Text(receipt)),

        DataCell(Text(supplier)),

        DataCell(Text(date)),

        DataCell(Text(amount)),

        DataCell(Text(vat)),

        DataCell(Text(status)),

        DataCell(
          Row(
            children: const [

              Icon(Icons.visibility, size: 20),

              SizedBox(width: 12),

              Icon(Icons.edit, size: 20),

              SizedBox(width: 12),

              Icon(Icons.delete, size: 20),

            ],
          ),
        ),

      ],
    );
  }
}