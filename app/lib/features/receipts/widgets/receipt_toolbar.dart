import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/primary_button.dart';
import '../../../data/database/tables/receipts.dart';
import '../../../providers/search_provider.dart';

class ReceiptToolbar extends ConsumerWidget {
  final VoidCallback onAdd;

  const ReceiptToolbar({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final category = ref.watch(receiptCategoryFilterProvider);

    return Wrap(
      spacing: 15,
      runSpacing: 15,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        SizedBox(
          width: 300,
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search receipts...",
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: (value) {
              ref.read(receiptSearchProvider.notifier).state = value;
            },
          ),
        ),

        DropdownButton<String?>(
          value: category,
          hint: const Text("All Categories"),
          items: [
            const DropdownMenuItem<String?>(
              value: null,
              child: Text("All Categories"),
            ),
            ...ReceiptCategories.values.map(
              (value) =>
                  DropdownMenuItem<String?>(value: value, child: Text(value)),
            ),
          ],
          onChanged: (value) {
            ref.read(receiptCategoryFilterProvider.notifier).state = value;
          },
        ),

        DropdownButton<String>(
          value: "All",
          items: const [
            DropdownMenuItem(value: "All", child: Text("All")),
            DropdownMenuItem(value: "Pending", child: Text("Pending")),
            DropdownMenuItem(value: "Approved", child: Text("Approved")),
            DropdownMenuItem(value: "Rejected", child: Text("Rejected")),
          ],
          onChanged: (_) {},
        ),

        PrimaryButton(text: "New Receipt", icon: Icons.add, onPressed: onAdd),

        IconButton(
          tooltip: "Refresh",
          icon: const Icon(Icons.refresh),
          onPressed: () {},
        ),

        IconButton(
          tooltip: "Export",
          icon: const Icon(Icons.download),
          onPressed: () {},
        ),
      ],
    );
  }
}
