import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/image_service.dart';
import '../../../core/widgets/forms/rb_money_field.dart';
import '../../../core/widgets/forms/rb_text_field.dart';
import '../../../data/database/app_database.dart';
import '../../../data/database/tables/receipts.dart';
import '../../../providers/receipt_provider.dart';

class EditReceiptDialog extends ConsumerStatefulWidget {
  final Receipt receipt;

  const EditReceiptDialog({super.key, required this.receipt});

  @override
  ConsumerState<EditReceiptDialog> createState() => _EditReceiptDialogState();
}

class _EditReceiptDialogState extends ConsumerState<EditReceiptDialog> {
  late TextEditingController supplierController;
  late TextEditingController amountController;
  late TextEditingController descriptionController;

  late String status;
  late String category;

  String? photoPath;

  @override
  void initState() {
    super.initState();

    supplierController = TextEditingController(text: widget.receipt.supplier);

    amountController = TextEditingController(
      text: widget.receipt.amount.toString(),
    );

    descriptionController = TextEditingController(
      text: widget.receipt.description,
    );

    status = widget.receipt.status;
    category = widget.receipt.category;
    photoPath = widget.receipt.photoPath;
  }

  @override
  void dispose() {
    supplierController.dispose();
    amountController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<void> _takePhoto() async {
    final path = await ImageService.pickFromCamera();

    if (path == null) return;

    setState(() {
      photoPath = path;
    });
  }

  Future<void> _pickPhoto() async {
    final path = await ImageService.pickFromGallery();

    if (path == null) return;

    setState(() {
      photoPath = path;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isAndroid = Platform.isAndroid;

    return AlertDialog(
      title: const Text("Edit Receipt"),
      content: SizedBox(
        width: 450,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RBTextField(label: "Supplier", controller: supplierController),

              const SizedBox(height: 16),

              RBMoneyField(label: "Amount", controller: amountController),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                initialValue: category,
                decoration: const InputDecoration(
                  labelText: "Category",
                  border: OutlineInputBorder(),
                ),
                items: ReceiptCategories.values
                    .map(
                      (value) =>
                          DropdownMenuItem(value: value, child: Text(value)),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      category = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                initialValue: status,
                decoration: const InputDecoration(
                  labelText: "Status",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: "Pending", child: Text("Pending")),
                  DropdownMenuItem(value: "Approved", child: Text("Approved")),
                  DropdownMenuItem(value: "Rejected", child: Text("Rejected")),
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

              const SizedBox(height: 24),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Receipt Photo",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  if (isAndroid)
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _takePhoto,
                        icon: const Icon(Icons.camera_alt),
                        label: const Text("Camera"),
                      ),
                    ),

                  if (isAndroid) const SizedBox(width: 12),

                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pickPhoto,
                      icon: const Icon(Icons.photo_library),
                      label: const Text("Gallery"),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              if (photoPath != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    File(photoPath!),
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                )
              else
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(child: Text("No photo selected")),
                ),

              if (photoPath != null)
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      photoPath = null;
                    });
                  },
                  icon: const Icon(Icons.delete),
                  label: const Text("Remove Photo"),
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
              amount: double.tryParse(amountController.text) ?? 0,
              status: status,
              category: category,
              description: descriptionController.text.trim(),
              photoPath: Value(photoPath),
            );

            await ref
                .read(receiptProvider.notifier)
                .updateReceipt(updatedReceipt);

            if (!context.mounted) return;

            Navigator.pop(context);
          },
          child: const Text("Save"),
        ),
      ],
    );
  }
}
