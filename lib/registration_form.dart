import 'package:flutter/material.dart';

class RegistrationForm extends StatefulWidget {
  const RegistrationForm({super.key});

  @override
  State<RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  final _formKey = GlobalKey<FormState>(); // Required for validation [cite: 262]
  final _name = TextEditingController();
  final _id = TextEditingController();
  final _email = TextEditingController();
  final _contact = TextEditingController();
  String? _yearLevel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Registration'), centerTitle: true),
      body: Container(
        // Custom background "CSS"
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.teal.shade200, Colors.white],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const Text("Register New Student", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
                      const SizedBox(height: 20),
                      // Rule: Not empty [cite: 262]
                      TextFormField(controller: _name, decoration: const InputDecoration(labelText: 'Full Name'), 
                        validator: (v) => (v == null || v.isEmpty) ? 'Name is required' : null),
                      const SizedBox(height: 15),
                      // Rule: Not empty [cite: 262]
                      TextFormField(controller: _id, decoration: const InputDecoration(labelText: 'Student ID'), 
                        validator: (v) => (v == null || v.isEmpty) ? 'ID is required' : null),
                      const SizedBox(height: 15),
                      // Rule: Must contain '@' and '.' [cite: 262, 273]
                      TextFormField(controller: _email, decoration: const InputDecoration(labelText: 'Email Address'),
                        validator: (v) => (v == null || !v.contains('@') || !v.contains('.')) ? 'Must contain @ and .' : null),
                      const SizedBox(height: 15),
                      // Dropdown for Year Level [cite: 275]
                      DropdownButtonFormField<String>(
                        value: _yearLevel,
                        decoration: const InputDecoration(labelText: 'Year Level'),
                        items: ['1st Year', '2nd Year', '3rd Year', '4th Year'].map((y) => DropdownMenuItem(value: y, child: Text(y))).toList(),
                        onChanged: (val) => setState(() => _yearLevel = val),
                        validator: (v) => v == null ? 'Please select year' : null,
                      ),
                      const SizedBox(height: 15),
                      // Rule: Exactly 11 digits [cite: 274]
                      TextFormField(controller: _contact, decoration: const InputDecoration(labelText: 'Contact Number'), keyboardType: TextInputType.phone,
                        validator: (v) => (v?.length != 11) ? 'Must be exactly 11 digits' : null),
                      const SizedBox(height: 25),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) { // Check validation [cite: 282]
                              Navigator.pushNamed(context, '/results', arguments: {
                                'name': _name.text, 'id': _id.text, 'email': _email.text, 'year': _yearLevel, 'contact': _contact.text,
                              });
                            }
                          },
                          child: const Text('SUBMIT'),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          _formKey.currentState?.reset(); // Reset form state [cite: 277, 282]
                          _name.clear(); _id.clear(); _email.clear(); _contact.clear();
                          setState(() => _yearLevel = null);
                        },
                        child: const Text('Reset Form'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}