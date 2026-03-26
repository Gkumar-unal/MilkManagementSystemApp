import 'package:flutter/material.dart';
import 'customer_info_screen.dart';



class OTPScreen extends StatelessWidget {

  final String phone;
  final String? role;

  const OTPScreen({Key? key, required this.phone, this.role}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("OTP Verification")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Text("OTP sent to $phone"),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CustomerInfoScreen(),
                  ),
                );
              },
              child: const Text("Verify OTP"),
            )

          ],
        ),
      ),
    );
  }
}