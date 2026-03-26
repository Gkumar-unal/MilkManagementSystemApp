import 'package:flutter/material.dart';
import '../customer/otp_screen.dart';
import 'farmer_registration_screen.dart';

class FarmerLoginScreen extends StatefulWidget {
  const FarmerLoginScreen({super.key});

  @override
  State<FarmerLoginScreen> createState() => _FarmerLoginScreenState();
}

class _FarmerLoginScreenState extends State<FarmerLoginScreen> {
  final phone = TextEditingController();

  String? validatePhone(String value) {
    if (value.isEmpty) return "Phone required";
    if (!RegExp(r'^[6-9]\d{9}$').hasMatch(value)) {
      return "Invalid Indian number";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Farmer Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: "Phone Number"),
            ),

            ElevatedButton(
              onPressed: () {
                String? error = validatePhone(phone.text);
                if (error != null) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(error)));
                  return;
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OTPScreen(
                      phone: phone.text,
                      role: "farmer",
                    ),
                  ),
                );
              },
              child: const Text("Send OTP"),
            ),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const FarmerRegistrationScreen()),
                );
              },
              child: const Text("New Farmer? Register"),
            ),
          ],
        ),
      ),
    );
  }
}