import 'package:flutter/material.dart';
import 'package:dmdms_app/screens/vendor/vendor_registration_screen.dart';
import 'package:dmdms_app/screens/customer/otp_screen.dart';

class VendorLoginScreen extends StatefulWidget {
  const VendorLoginScreen({super.key});

  @override
  State<VendorLoginScreen> createState() => _VendorLoginScreenState();
}

class _VendorLoginScreenState extends State<VendorLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();

  bool isNewVendor = true; // simulate old/new

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vendor Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                decoration: const InputDecoration(
                  labelText: "Phone Number",
                  prefixText: "+91 ",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Phone number required";
                  }

                  RegExp indianPhone = RegExp(r'^[6-9]\d{9}$');

                  if (!indianPhone.hasMatch(value)) {
                    return "Enter valid Indian number";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {

                  if (_formKey.currentState!.validate()) {

                    if (isNewVendor) {

                      Navigator.push<void>(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) {
                            return Scaffold(
                              appBar: AppBar(title: const Text('Vendor Registration (placeholder)')),
                              body: Center(child: Text('Vendor registration for +91 ${phoneController.text}')),
                            );
                          },
                        ),
                      );

                    } else {

                      Navigator.push<void>(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) {
                            return Scaffold(
                              appBar: AppBar(title: const Text('OTP (placeholder)')),
                              body: Center(child: Text('OTP for +91 ${phoneController.text}')),
                            );
                          },
                        ),
                      );

                    }

                  }

                },
                child: const Text("Continue"),
              )

            ],
          ),
        ),
      ),
    );
  }
}