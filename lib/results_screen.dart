import 'package:flutter/material.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(title: const Text('Registration Summary'), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle_outline, size: 80, color: Colors.teal),
              const SizedBox(height: 20),
              const Text("Student Profile Created", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const Divider(height: 40),
              // List display of values [cite: 276]
              _buildRow("Full Name", args['name']),
              _buildRow("Student ID", args['id']),
              _buildRow("Email", args['email']),
              _buildRow("Year Level", args['year']),
              _buildRow("Contact", args['contact']),
              const Spacer(),
              ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text("Back to Registration")),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(value, style: const TextStyle(fontSize: 16, color: Colors.black54)),
        ],
      ),
    );
  }
}