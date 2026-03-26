import 'package:flutter/material.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reports")),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Text('Reports will be shown here.'),
        ),
      ),
    );
  }
}