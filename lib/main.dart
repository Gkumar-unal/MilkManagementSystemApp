import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

// --- MAIN ENTRY POINT ---
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // Initialize Firebase
  runApp(const MilkMgmtApp());
}

class MilkMgmtApp extends StatelessWidget {
  const MilkMgmtApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const RoleSelectionScreen(),
    );
  }
}

// --- ROLE SELECTION (Key for Management Systems) ---
class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:,
        ),
      ),
    );
  }
}

// --- CUSTOMER INFO SCREEN (With Firebase Saving) ---
class CustomerInfoScreen extends StatefulWidget {
  const CustomerInfoScreen({super.key});

  @override
  State<CustomerInfoScreen> createState() => _CustomerInfoScreenState();
}

class _CustomerInfoScreenState extends State<CustomerInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final addressController = TextEditingController();

  Future<void> saveCustomerData() async {
    if (_formKey.currentState!.validate()) {
      // Save to Firebase Firestore
      await FirebaseFirestore.instance.collection('users').add({
        'name': nameController.text,
        'address': addressController.text,
        'role': 'customer',
        'timestamp': FieldValue.serverTimestamp(),
      });
      
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Profile Saved to Cloud!")));
      Navigator.push(context, MaterialPageRoute(builder: (context) => const MilkBookingScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Complete Profile")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: nameController, decoration: const InputDecoration(labelText: "Full Name", border: OutlineInputBorder())),
              const SizedBox(height: 20),
              TextFormField(controller: addressController, decoration: const InputDecoration(labelText: "Delivery Address", border: OutlineInputBorder())),
              const SizedBox(height: 30),
              // PRO FEATURE: Placeholder for Google Maps Location Picker
              Container(height: 150, color: Colors.blue[50], child: const Center(child: Text("📍 Map Location Picked"))),
              const SizedBox(height: 30),
              ElevatedButton(onPressed: saveCustomerData, child: const Text("Save & Continue")),
            ],
          ),
        ),
      ),
    );
  }
}

// --- MILK BOOKING (Real-Time Order Feature) ---
class MilkBookingScreen extends StatefulWidget {
  const MilkBookingScreen({super.key});

  @override
  State<MilkBookingScreen> createState() => _MilkBookingScreenState();
}

class _MilkBookingScreenState extends State<MilkBookingScreen> {
  String selectedMilk = "Cow Milk";
  bool isSubscription = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Place Order")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children:,
              onChanged: (v) => setState(() => selectedMilk = v!),
              decoration: const InputDecoration(labelText: "Milk Type"),
            ),
            SwitchListTile(
              title: const Text("Daily Subscription"),
              subtitle: const Text("Automate daily morning delivery"),
              value: isSubscription,
              onChanged: (v) => setState(() => isSubscription = v),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
              onPressed: () {
                // Logic to push Order to 'orders' collection in Firebase
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Order Placed Successfully!")));
              },
              child: const Text("Confirm Order"),
            )
          ],
        ),
      ),
    );
  }
}

// --- VENDOR DASHBOARD (Real-Time Management) ---
class VendorDashboard extends StatelessWidget {
  const VendorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vendor Panel")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('orders').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          
          return ListView(
            padding: const EdgeInsets.all(10),
            children:,
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String title, String value) {
    return Card(
      child: ListTile(title: Text(title), trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
    );
  }
}
