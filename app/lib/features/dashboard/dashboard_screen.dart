import 'package:flutter/material.dart';

import '../../core/widgets/page_title.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/rb_stat_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final desktop = MediaQuery.of(context).size.width > 1100;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageTitle(
            title: "Dashboard",
            subtitle: "Here's your business overview for today.",
          ),

          const SizedBox(height: 35),

          Wrap(
            spacing: 25,
            runSpacing: 25,
            children: const [
              RBStatCard(
                icon: Icons.account_balance_wallet,
                color: Colors.green,
                value: "R125 000",
                title: "Current Balance",
                subtitle: "+12% this month",
              ),
              RBStatCard(
                icon: Icons.receipt_long,
                color: Colors.orange,
                value: "45",
                title: "Receipts",
                subtitle: "3 added today",
              ),
              RBStatCard(
                icon: Icons.pending_actions,
                color: Colors.red,
                value: "8",
                title: "Pending",
                subtitle: "Awaiting review",
              ),
              RBStatCard(
                icon: Icons.people,
                color: Colors.blue,
                value: "15",
                title: "Users",
                subtitle: "12 active",
              ),
            ],
          ),

          const SizedBox(height: 45),

          const PageTitle(
            title: "Quick Actions",
            subtitle: "Frequently used actions",
          ),

          const SizedBox(height: 20),

          Wrap(
            spacing: 15,
            runSpacing: 15,
            children: [
              PrimaryButton(
                text: "New Receipt",
                icon: Icons.add,
                onPressed: () {},
              ),
              PrimaryButton(
                text: "Petty Cash",
                icon: Icons.account_balance_wallet,
                onPressed: () {},
              ),
              PrimaryButton(
                text: "Print Report",
                icon: Icons.print,
                onPressed: () {},
              ),
              PrimaryButton(
                text: "Users",
                icon: Icons.people,
                onPressed: () {},
              ),
            ],
          ),

          const SizedBox(height: 45),

          desktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: _recentReceipts(),
                    ),
                    const SizedBox(width: 25),
                    Expanded(
                      child: _notifications(),
                    ),
                  ],
                )
              : Column(
                  children: [
                    _recentReceipts(),
                    const SizedBox(height: 25),
                    _notifications(),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _recentReceipts() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Recent Receipts",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(label: Text("Date")),
                  DataColumn(label: Text("Supplier")),
                  DataColumn(label: Text("Amount")),
                  DataColumn(label: Text("Status")),
                ],
                rows: const [
                  DataRow(cells: [
                    DataCell(Text("06 Jul")),
                    DataCell(Text("Builders")),
                    DataCell(Text("R2 450")),
                    DataCell(Text("Approved")),
                  ]),
                  DataRow(cells: [
                    DataCell(Text("05 Jul")),
                    DataCell(Text("Makro")),
                    DataCell(Text("R980")),
                    DataCell(Text("Pending")),
                  ]),
                  DataRow(cells: [
                    DataCell(Text("04 Jul")),
                    DataCell(Text("Takealot")),
                    DataCell(Text("R620")),
                    DataCell(Text("Approved")),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _notifications() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Notifications",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.orange.withValues(alpha: .15),
                child: const Icon(Icons.warning_amber, color: Colors.orange),
              ),
              title: const Text("Low Petty Cash"),
              subtitle: const Text("Current balance below threshold"),
            ),

            ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue.withValues(alpha: .15),
                child: const Icon(Icons.receipt_long, color: Colors.blue),
              ),
              title: const Text("3 Receipts Pending"),
              subtitle: const Text("Waiting for approval"),
            ),

            ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green.withValues(alpha: .15),
                child: const Icon(Icons.person, color: Colors.green),
              ),
              title: const Text("New User Added"),
              subtitle: const Text("John Smith joined today"),
            ),
          ],
        ),
      ),
    );
  }
}