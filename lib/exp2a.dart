import 'package:flutter/material.dart';

class Exp2A extends StatelessWidget {
  const Exp2A({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exp 2(a): Basic Widgets'), backgroundColor: Colors.blue, foregroundColor: Colors.white, centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const CircleAvatar(radius: 40, backgroundColor: Colors.blue, child: Icon(Icons.person, size: 50, color: Colors.white)),
                    const SizedBox(height: 8),
                    const Text('Rakshitha', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const Text('Flutter Developer', style: TextStyle(color: Colors.grey)),
                    const Divider(height: 20),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(children: [Icon(Icons.code, color: Colors.blue), Text('Widgets')]),
                        Column(children: [Icon(Icons.star, color: Colors.amber), Text('Rating 5.0')]),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(8)),
              child: const Text('Hi, I am Rakshitha! Demonstrating basic Flutter UI widgets.', style: TextStyle(fontSize: 13)),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: ElevatedButton(onPressed: () {}, child: const Text('Elevated'))),
                const SizedBox(width: 8),
                Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('Outlined'))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}