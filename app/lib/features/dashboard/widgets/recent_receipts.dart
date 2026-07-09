import 'package:flutter/material.dart';

class RecentReceipts extends StatelessWidget {
  const RecentReceipts({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Recent Receipts",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            DataTable(
              columns: const [

                DataColumn(label: Text("Date")),

                DataColumn(label: Text("Supplier")),

                DataColumn(label: Text("Amount")),

                DataColumn(label: Text("Status")),

              ],
              rows: const [

                DataRow(cells: [

                  DataCell(Text("06 Jul")),

                  DataCell(Text("Builders")),

                  DataCell(Text("R2 450")),

                  DataCell(Text("Approved")),

                ]),

                DataRow(cells: [

                  DataCell(Text("05 Jul")),

                  DataCell(Text("Makro")),

                  DataCell(Text("R980")),

                  DataCell(Text("Pending")),

                ]),

                DataRow(cells: [

                  DataCell(Text("04 Jul")),

                  DataCell(Text("Takealot")),

                  DataCell(Text("R620")),

                  DataCell(Text("Approved")),

                ]),

              ],
            )

          ],
        ),
      ),
    );
  }
}