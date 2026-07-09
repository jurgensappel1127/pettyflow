import 'package:flutter/material.dart';

class AddReceiptDialog extends StatelessWidget {
  const AddReceiptDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        "New Receipt",
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),

      content: SizedBox(
        width: 500,

        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [

              TextField(
                decoration: InputDecoration(
                  labelText: "Receipt Number",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                decoration: InputDecoration(
                  labelText: "Supplier",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                decoration: InputDecoration(
                  labelText: "Amount",
                  prefixText: "R ",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 20),

              TextField(
                decoration: InputDecoration(
                  labelText: "VAT",
                  prefixText: "R ",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: "Category",
                  border: OutlineInputBorder(),
                ),

                items: const [

                  DropdownMenuItem(
                    value: "Fuel",
                    child: Text("Fuel"),
                  ),

                  DropdownMenuItem(
                    value: "Tools",
                    child: Text("Tools"),
                  ),

                  DropdownMenuItem(
                    value: "Office",
                    child: Text("Office"),
                  ),

                  DropdownMenuItem(
                    value: "Accommodation",
                    child: Text("Accommodation"),
                  ),

                ],

                onChanged: (_) {},
              ),

              const SizedBox(height: 20),

              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: "Notes",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.upload_file),
                label: const Text("Upload Receipt Image"),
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

        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text("Save"),
        ),

      ],
    );
  }
}