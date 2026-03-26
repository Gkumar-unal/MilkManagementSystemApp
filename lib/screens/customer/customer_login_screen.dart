import 'package:flutter/material.dart';
import 'package:dmdms_app/screens/customer/otp_screen.dart';

class CustomerLoginScreen extends StatefulWidget {
  const CustomerLoginScreen({super.key});

  @override
  State<CustomerLoginScreen> createState() => _CustomerLoginScreenState();
}

class _CustomerLoginScreenState extends State<CustomerLoginScreen> {

  final _formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Customer Login")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                maxLength:10,

                decoration: const InputDecoration(
                  labelText: "Phone Number",
                  prefixText: "+91 ",
                  border: OutlineInputBorder(),
                ),

                validator: (value){

                  if(value==null || value.isEmpty){
                    return "Phone number required";
                  }

                  RegExp indianPhone = RegExp(r'^[6-9]\d{9}$');

                  if(!indianPhone.hasMatch(value)){
                    return "Enter valid Indian phone number";
                  }

                  return null;
                },
              ),

              const SizedBox(height:30),

              ElevatedButton(
                onPressed:(){

                  if(_formKey.currentState!.validate()){

                    Navigator.push<void>(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) {
                          return Scaffold(
                            appBar: AppBar(title: const Text('OTP (placeholder)')),
                            body: Center(
                              child: Text('OTP screen for +91 ${phoneController.text}'),
                            ),
                          );
                        },
                      ),
                    );

                  }

                },

                child: const Text("Send OTP"),
              )

            ],
          ),
        ),
      ),
    );
  }
}