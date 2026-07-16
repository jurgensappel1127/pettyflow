import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/image_service.dart';
import '../../../core/widgets/forms/rb_money_field.dart';
import '../../../core/widgets/forms/rb_text_field.dart';
import '../../../data/database/tables/receipts.dart';
import '../../../providers/receipt_provider.dart';

class AddReceiptDialog extends ConsumerStatefulWidget {
  const AddReceiptDialog({super.key});

  @override
  ConsumerState<AddReceiptDialog> createState() => _AddReceiptDialogState();
}

class _AddReceiptDialogState extends ConsumerState<AddReceiptDialog> {
  final supplierController = TextEditingController();
  final amountController = TextEditingController();
  final descriptionController = TextEditingController();

  String status = "Pending";
  String category = ReceiptCategories.other;

  String? photoPath;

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
      title: const Text("New Receipt"),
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

            final amount = double.tryParse(amountController.text) ?? 0;

            final receiptsAsync = ref.read(receiptProvider);

            final receipts = receiptsAsync.value ?? [];

            final nextNumber = receipts.length + 1;

            await ref
                .read(receiptProvider.notifier)
                .addReceipt(
                  receiptNumber: "RC-${nextNumber.toString().padLeft(4, '0')}",
                  supplier: supplierController.text.trim(),
                  amount: amount,
                  date: DateTime.now(),
                  status: status,
                  category: category,
                  description: descriptionController.text.trim(),
                  photoPath: photoPath,
                );

            if (!context.mounted) return;

            Navigator.of(context).pop();
          },
          child: const Text("Save"),
        ),
      ],
    );
  }
}
