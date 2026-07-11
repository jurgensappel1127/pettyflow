import 'package:flutter/material.dart';

import '../../core/responsive/responsive.dart';
import '../dashboard/dashboard_screen.dart';
import '../receipts/screens/receipts_screen.dart';
import 'widgets/app_drawer.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    DashboardScreen(),

    ReceiptsScreen(),

    Center(
      child: Text(
        "Petty Cash",
        style: TextStyle(fontSize: 32),
      ),
    ),

    Center(
      child: Text(
        "Users",
        style: TextStyle(fontSize: 32),
      ),
    ),

    Center(
      child: Text(
        "Reports",
        style: TextStyle(fontSize: 32),
      ),
    ),

    Center(
      child: Text(
        "Settings",
        style: TextStyle(fontSize: 32),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final mobile = Responsive.isMobile(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("PettyFlow"),
        leading: mobile
            ? Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              )
            : null,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {},
            icon: const Badge(
              label: Text("3"),
              child: Icon(Icons.notifications),
            ),
          ),
          const SizedBox(width: 10),
          const CircleAvatar(
            child: Icon(Icons.person),
          ),
          const SizedBox(width: 20),
        ],
      ),

      drawer: mobile
          ? AppDrawer(
              selectedIndex: selectedIndex,
              onSelected: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
            )
          : null,

      body: mobile
          ? pages[selectedIndex]
          : Row(
              children: [
                NavigationRail(
                  extended: true,
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.dashboard),
                      label: Text("Dashboard"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.receipt_long),
                      label: Text("Receipts"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.payments),
                      label: Text("Petty Cash"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.people),
                      label: Text("Users"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.bar_chart),
                      label: Text("Reports"),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.settings),
                      label: Text("Settings"),
                    ),
                  ],
                ),

                const VerticalDivider(width: 1),

                Expanded(
                  child: pages[selectedIndex],
                ),
              ],
            ),
    );
  }
}