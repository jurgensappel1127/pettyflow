import 'package:flutter/material.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  Widget button(
    IconData icon,
    String title,
  ) {
    return FilledButton.icon(
      onPressed: () {},
      icon: Icon(icon),
      label: Text(title),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 15,
      runSpacing: 15,
      children: [

        button(Icons.add, "New Receipt"),

        button(Icons.payments, "Petty Cash"),

        button(Icons.print, "Print Report"),

        button(Icons.people, "Users"),

      ],
    );
  }
}