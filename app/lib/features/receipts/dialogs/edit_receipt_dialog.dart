import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../providers/receipt_provider.dart';
import '../../../core/widgets/forms/rb_money_field.dart';
import '../../../core/widgets/forms/rb_text_field.dart';

class EditReceiptDialog extends ConsumerStatefulWidget {
  final Receipt receipt;

  const EditReceiptDialog({
    super.key,
    required this.receipt,
  });

  @override
  ConsumerState<EditReceiptDialog> createState() =>
      _EditReceiptDialogState();
}

class _EditReceiptDialogState
    extends ConsumerState<EditReceiptDialog> {
  late TextEditingController supplierController;
  late TextEditingController amountController;
  late TextEditingController descriptionController;

  late String status;

  @override
  void initState() {
    super.initState();

    supplierController =
        TextEditingController(text: widget.receipt.supplier);

    amountController = TextEditingController(
      text: widget.receipt.amount.toString(),
    );

    descriptionController = TextEditingController(
      text: widget.receipt.description,
    );

    status = widget.receipt.status;
  }

  @override
  void dispose() {
    supplierController.dispose();
    amountController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Edit Receipt"),

      content: SizedBox(
        width: 450,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RBTextField(
                label: "Supplier",
                controller: supplierController,
              ),

              const SizedBox(height: 16),

              RBMoneyField(
                label: "Amount",
                controller: amountController,
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                initialValue: status,
                decoration: const InputDecoration(
                  labelText: "Status",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "Pending",
                    child: Text("Pending"),
                  ),
                  DropdownMenuItem(
                    value: "Approved",
                    child: Text("Approved"),
                  ),
                  DropdownMenuItem(
                    value: "Rejected",
                    child: Text("Rejected"),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      status = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 16),

              RBTextField(
                label: "Description",
                controller: descriptionController,
              ),
            ],
          ),
        ),
      ),

      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text("Cancel"),
        ),

        FilledButton(
          onPressed: () async {
            final updatedReceipt = widget.receipt.copyWith(
              supplier: supplierController.text.trim(),
              amount:
                  double.tryParse(amountController.text) ?? 0,
              status: status,
              description:
                  descriptionController.text.trim(),
            );

            await ref
                .read(receiptProvider.notifier)
                .updateReceipt(updatedReceipt);

            if (!mounted) return;

            Navigator.pop(context);
          },
          child: const Text("Save"),
        ),
      ],
    );
  }
}