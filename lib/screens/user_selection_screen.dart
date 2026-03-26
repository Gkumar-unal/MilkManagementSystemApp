import 'package:flutter/material.dart';
import 'customer/customer_login_screen.dart';
import 'vendor/vendor_login_screen.dart';
import 'farmer/farmer_login_screen.dart';

class UserSelectionScreen extends StatelessWidget {
  const UserSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Select User Type"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CustomerLoginScreen(),
                  ),
                );
              },
              child: const Text("Customer"),
            ),

            const SizedBox(height:20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const VendorLoginScreen(),
                  ),
                );
              },
              child: const Text("Vendor"),
            ),

            const SizedBox(height:20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FarmerLoginScreen(),
                  ),
                );
              },
              child: const Text("Farmer"),
            ),

          ],
        ),
      ),
    );
  }
}