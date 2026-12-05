import 'package:flutter/material.dart';

class Exp5A extends StatelessWidget {
  const Exp5A({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exp 5(a): Stateful vs Stateless'), backgroundColor: Colors.blueAccent, foregroundColor: Colors.white, centerTitle: true),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            StatelessProfileCard(userName: 'Rakshitha'),
            SizedBox(height: 16),
            StatefulCounterCard(),
          ],
        ),
      ),
    );
  }
}

class StatelessProfileCard extends StatelessWidget {
  final String userName;
  const StatelessProfileCard({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          Text('Stateless Widget (Static)', style: TextStyle(color: Colors.blueAccent.shade700, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const CircleAvatar(radius: 30, child: Icon(Icons.person, size: 30)),
          const SizedBox(height: 6),
          Text(userName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Text('UI cannot be re-rendered internally.', style: TextStyle(fontSize: 12, color: Colors.grey)),
        ]),
      ),
    );
  }
}

class StatefulCounterCard extends StatefulWidget {
  const StatefulCounterCard({super.key});
  @override
  State<StatefulCounterCard> createState() => _StatefulCounterCardState();
}

class _StatefulCounterCardState extends State<StatefulCounterCard> {
  int _labCount = 0;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          const Text('Stateful Widget (Dynamic)', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Completed Labs: $_labCount', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: () => setState(() => _labCount++), child: const Text('Add Lab')),
              const SizedBox(width: 8),
              OutlinedButton(onPressed: () => setState(() => _labCount = 0), child: const Text('Reset')),
            ],
          ),
        ]),
      ),
    );
  }
}