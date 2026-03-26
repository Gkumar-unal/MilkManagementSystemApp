import 'package:flutter/material.dart';
import 'add_customer_screen.dart';
import 'milk_entry_screen.dart';
import 'order_request_screen.dart';
import 'report_screen.dart';
import 'upi_screen.dart';

class VendorDashboard extends StatelessWidget {
  const VendorDashboard({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Vendor Dashboard"),
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          color: Colors.grey,
          child: const Text(
            "Waiting for Admin Approval",
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
            ),
          ),
        ),
      ),
    
      drawer: Drawer(
        child: ListView(
          children: [

            const DrawerHeader(
              child: Text("Menu", style: TextStyle(fontSize: 20)),
            ),

            ListTile(
              title: const Text("Add Customer"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AddCustomerScreen()));
              },
            ),

            ListTile(
              title: const Text("Milk Entry"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const MilkEntryScreen()));
              },
            ),

            ListTile(
              title: const Text("Order Requests"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const OrderRequestScreen()));
              },
            ),

            ListTile(
              title: const Text("Reports"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ReportScreen()));
              },
            ),

            ListTile(
              title: const Text("UPI Details"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const UpiScreen()));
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
    );
  }
}
