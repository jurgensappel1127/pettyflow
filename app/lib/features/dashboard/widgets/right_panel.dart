import 'package:flutter/material.dart';

class RightPanel extends StatelessWidget {
  const RightPanel({super.key});

  Widget notification(
    IconData icon,
    Color color,
    String title,
    String subtitle,
  ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.15),
        child: Icon(icon, color: color),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      dense: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Notifications",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                notification(
                  Icons.warning_amber_rounded,
                  Colors.orange,
                  "Low Petty Cash",
                  "Current balance below threshold",
                ),

                notification(
                  Icons.receipt_long,
                  Colors.blue,
                  "3 Receipts Pending",
                  "Waiting for approval",
                ),

                notification(
                  Icons.person,
                  Colors.green,
                  "New User Added",
                  "John Smith joined today",
                ),

              ],
            ),
          ),
        ),

        const SizedBox(height: 25),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Today's Activity",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                const ListTile(
                  leading: Icon(Icons.check_circle, color: Colors.green),
                  title: Text("Receipt Approved"),
                  subtitle: Text("5 minutes ago"),
                ),

                const ListTile(
                  leading: Icon(Icons.add_circle, color: Colors.blue),
                  title: Text("Petty Cash Added"),
                  subtitle: Text("1 hour ago"),
                ),

                const ListTile(
                  leading: Icon(Icons.print, color: Colors.orange),
                  title: Text("Report Generated"),
                  subtitle: Text("Today"),
                ),

              ],
            ),
          ),
        ),

      ],
    );
  }
}