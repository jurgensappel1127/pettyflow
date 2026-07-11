import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const AppDrawer({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.apps, size: 48),
                  SizedBox(height: 12),
                  Text(
                    "PettyFlow",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            _tile(context, 0, Icons.dashboard, "Dashboard"),
            _tile(context, 1, Icons.receipt_long, "Receipts"),
            _tile(context, 2, Icons.payments, "Petty Cash"),
            _tile(context, 3, Icons.people, "Users"),
            _tile(context, 4, Icons.bar_chart, "Reports"),
            _tile(context, 5, Icons.settings, "Settings"),
          ],
        ),
      ),
    );
  }

  Widget _tile(
    BuildContext context,
    int index,
    IconData icon,
    String title,
  ) {
    return ListTile(
      selected: selectedIndex == index,
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        onSelected(index);
      },
    );
  }
}