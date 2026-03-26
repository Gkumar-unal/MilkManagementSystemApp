import 'package:flutter/material.dart';
import 'milk_order_screen.dart';
import 'profile_screen.dart';
import 'history_screen.dart';
import 'regular_dasboard.dart';

class CustomerDashboard extends StatelessWidget {
  const CustomerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Customer Dashboard")),
      drawer: Drawer(
        child: ListView(
          children: [

            const DrawerHeader(
              child: Text("Menu", style: TextStyle(fontSize: 20)),
            ),

            ListTile(
              title: const Text("Profile"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ProfileScreen()));
              },
            ),

            ListTile(
              title: const Text("History"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const HistoryScreen()));
              },
            ),

            ListTile(
              title: const Text("Logout"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              child: const Text("Order Milk"),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const MilkOrderScreen()));
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              child: const Text("Regular Dashboard"),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const RegularDashboard()));
              },
            ),

          ],
        ),
      ),
    );
  }
}