import 'package:flutter/material.dart';

class Exp7AScreen extends StatefulWidget {
  const Exp7AScreen({super.key});
  @override
  State<Exp7AScreen> createState() => _Exp7AScreenState();
}

class _Exp7AScreenState extends State<Exp7AScreen> {
  String gender = 'Female';
  bool terms = false;
  double exp = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exp 7(a): Form Input Fields'), backgroundColor: const Color(0xFF0F172A), foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('User Registration Form', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            TextField(decoration: InputDecoration(labelText: 'Full Name', prefixIcon: const Icon(Icons.person), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
            const SizedBox(height: 10),
            TextField(keyboardType: TextInputType.emailAddress, decoration: InputDecoration(labelText: 'Email Address', prefixIcon: const Icon(Icons.email), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(value: gender, decoration: InputDecoration(labelText: 'Gender', prefixIcon: const Icon(Icons.people), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))), items: ['Male', 'Female', 'Other'].map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(), onChanged: (v) => setState(() => gender = v!)),
            const SizedBox(height: 12),
            Text('Skill Level: ${exp.toInt()} Years', style: const TextStyle(fontWeight: FontWeight.w600)),
            Slider(value: exp, min: 0, max: 10, divisions: 10, label: '${exp.toInt()} Yrs', onChanged: (v) => setState(() => exp = v)),
            CheckboxListTile(title: const Text('I accept the Terms and Conditions'), value: terms, onChanged: (v) => setState(() => terms = v ?? false)),
          ],
        ),
      ),
    );
  }
}