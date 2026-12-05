import 'package:flutter/material.dart';

class Exp2B extends StatelessWidget {
  const Exp2B({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exp 2(b): Layouts Architecture'), backgroundColor: Colors.indigo, foregroundColor: Colors.white, centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('1. Stack Layout:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            SizedBox(
              height: 150,
              child: Stack(
                children: [
                  Container(height: 110, width: double.infinity, color: Colors.indigo.shade400, child: const Padding(padding: EdgeInsets.all(12), child: Text('Profile Header', style: TextStyle(color: Colors.white)))),
                  Positioned(bottom: 0, left: 16, child: CircleAvatar(radius: 35, backgroundColor: Colors.white, child: CircleAvatar(radius: 31, backgroundColor: Colors.indigo.shade100, child: const Icon(Icons.person, size: 40, color: Colors.indigo)))),
                ],
              ),
            ),
            const Divider(height: 24),
            const Text('2. Row & Expanded:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: Container(padding: const EdgeInsets.all(12), color: Colors.indigo.shade100, child: const Center(child: Text('Flex 1')))),
                const SizedBox(width: 8),
                Expanded(flex: 2, child: Container(padding: const EdgeInsets.all(12), color: Colors.indigo.shade300, child: const Center(child: Text('Flex 2', style: TextStyle(color: Colors.white))))),
              ],
            ),
            const Divider(height: 24),
            const Text('3. Column Layout:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('• Layout Concept'), Text('• Rows & Columns'), Text('• Flexible Space')]),
            ),
          ],
        ),
      ),
    );
  }
}