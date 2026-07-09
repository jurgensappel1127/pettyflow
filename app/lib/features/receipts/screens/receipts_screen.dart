import 'package:flutter/material.dart';

import '../../../core/widgets/page_title.dart';
import '../dialogs/add_receipt_dialog.dart';
import '../widgets/receipt_table.dart';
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
              showDialog(
                context: context,
                builder: (_) => const AddReceiptDialog(),
              );
            },
          ),

          const SizedBox(height: 30),

          const ReceiptTable(),
        ],
      ),
    );
  }
}