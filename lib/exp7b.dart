import 'package:flutter/material.dart';

class Exp7BScreen extends StatefulWidget {
  const Exp7BScreen({super.key});
  @override
  State<Exp7BScreen> createState() => _Exp7BScreenState();
}

class _Exp7BScreenState extends State<Exp7BScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userCtrl = TextEditingController(), _emailCtrl = TextEditingController(), _passCtrl = TextEditingController();

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Form Submitted Successfully!'), backgroundColor: Colors.green));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exp 7(b): Form Validation'), backgroundColor: const Color(0xFF0284C7), foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Validation & Error Handling', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              TextFormField(controller: _userCtrl, decoration: InputDecoration(labelText: 'Username', prefixIcon: const Icon(Icons.account_circle), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))), validator: (v) => (v == null || v.trim().length < 4) ? 'Enter at least 4 characters' : null),
              const SizedBox(height: 10),
              TextFormField(controller: _emailCtrl, keyboardType: TextInputType.emailAddress, decoration: InputDecoration(labelText: 'Email', prefixIcon: const Icon(Icons.email), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))), validator: (v) => (v == null || !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(v.trim())) ? 'Enter a valid email' : null),
              const SizedBox(height: 10),
              TextFormField(controller: _passCtrl, obscureText: true, decoration: InputDecoration(labelText: 'Password', prefixIcon: const Icon(Icons.lock), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))), validator: (v) => (v == null || v.length < 6) ? 'Must be at least 6 characters' : null),
              const SizedBox(height: 16),
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0284C7), foregroundColor: Colors.white), onPressed: _submitForm, child: const Text('Validate & Submit')),
            ],
          ),
        ),
      ),
    );
  }
}