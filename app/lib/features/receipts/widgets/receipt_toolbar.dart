import 'package:flutter/material.dart';

import '../../../core/widgets/primary_button.dart';

class ReceiptToolbar extends StatelessWidget {
  final VoidCallback onAdd;

  const ReceiptToolbar({
    super.key,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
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
          ),
        ),

        DropdownButton<String>(
          hint: const Text("Status"),
          items: const [

            DropdownMenuItem(
              value: "All",
              child: Text("All"),
            ),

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
          onChanged: (_) {},
        ),

        PrimaryButton(
          text: "New Receipt",
          icon: Icons.add,
          onPressed: onAdd,
        ),

        IconButton(
          onPressed: () {},
          tooltip: "Refresh",
          icon: const Icon(Icons.refresh),
        ),

        IconButton(
          onPressed: () {},
          tooltip: "Export",
          icon: const Icon(Icons.download),
        ),

      ],
    );
  }
}