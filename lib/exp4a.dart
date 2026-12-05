import 'package:flutter/material.dart';

class Exp4A extends StatefulWidget {
  const Exp4A({super.key});
  @override
  State<Exp4A> createState() => _Exp4AState();
}

class _Exp4AState extends State<Exp4A> {
  String feedback = 'No feedback received yet.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exp 4(a): Navigator Navigation'), backgroundColor: Colors.orange.shade800, foregroundColor: Colors.white, centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(children: [
                  CircleAvatar(radius: 36, child: Icon(Icons.alt_route_rounded, size: 36)),
                  SizedBox(height: 8),
                  Text('Rakshitha', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text('Navigation Stack Demo (Push & Pop)', style: TextStyle(fontSize: 12, color: Colors.grey)),
                ]),
              ),
            ),
            const SizedBox(height: 16),
            Container(padding: const EdgeInsets.all(12), color: Colors.orange.shade50, child: Text('Result: $feedback', style: const TextStyle(fontWeight: FontWeight.bold))),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => const DetailScreen(name: 'Rakshitha', role: 'Flutter Developer')));
                if (result != null) setState(() => feedback = result.toString());
              },
              child: const Text('View Profile Details'),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final String name, role;
  const DetailScreen({super.key, required this.name, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$name\'s Details'), backgroundColor: Colors.orange.shade800, foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Role: $role', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () => Navigator.pop(context, 'Approved by $name'), child: const Text('Send "Approved" Feedback')),
            const SizedBox(height: 10),
            OutlinedButton(onPressed: () => Navigator.pop(context, 'Needs Review'), child: const Text('Send "Needs Review" Feedback')),
          ],
        ),
      ),
    );
  }
}