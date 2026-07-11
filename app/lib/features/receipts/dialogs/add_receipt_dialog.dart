import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/forms/rb_money_field.dart';
import '../../../core/widgets/forms/rb_text_field.dart';
import '../../../providers/receipt_provider.dart';

class AddReceiptDialog extends ConsumerStatefulWidget {
  const AddReceiptDialog({super.key});

  @override
  ConsumerState<AddReceiptDialog> createState() =>
      _AddReceiptDialogState();
}

class _AddReceiptDialogState
    extends ConsumerState<AddReceiptDialog> {
  final supplierController = TextEditingController();
  final amountController = TextEditingController();
  final descriptionController = TextEditingController();

  String status = "Pending";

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
      title: const Text("New Receipt"),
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
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        FilledButton(
          onPressed: () async {
            if (supplierController.text.trim().isEmpty) {
              return;
            }

            final amount =
                double.tryParse(amountController.text) ?? 0;

            final receiptsAsync = ref.read(receiptProvider);

            final receipts = receiptsAsync.value ?? [];

            final nextNumber = receipts.length + 1;

            await ref.read(receiptProvider.notifier).addReceipt(
                  receiptNumber:
                      "RC-${nextNumber.toString().padLeft(4, '0')}",
                  supplier: supplierController.text.trim(),
                  amount: amount,
                  date: DateTime.now(),
                  status: status,
                  description:
                      descriptionController.text.trim(),
                );

            if (!mounted) return;

            Navigator.of(context).pop();
          },
          child: const Text("Save"),
        ),
      ],
    );
  }
}