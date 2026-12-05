import 'package:flutter/material.dart';

// Student Model Class (Dart OOP Concept)
class Student {
  final String name;
  final String rollNo;
  final String branch;
  final double cgpa;

  Student({
    required this.name,
    required this.rollNo,
    required this.branch,
    required this.cgpa,
  });

  String getGrade() {
    if (cgpa >= 9.0) return 'Distinction (A+)';
    if (cgpa >= 8.0) return 'First Class (A)';
    return 'Pass Class (B)';
  }
}

class Exp1BScreen extends StatelessWidget {
  const Exp1BScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dart Language Basics Demo Data
    final Student currentStudent = Student(
      name: 'Rakshitha',
      rollNo: '24KP1A61CO',
      branch: 'AIML',
      cgpa: 9.2,
    );

    final List<String> subjects = [
      'Flutter UI Design',
      'Dart Programming',
      'Machine Learning',
      'Data Structures'
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Exp 1(b): Dart Language Basics'),
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Student Profile Card (OOP Class Result)
            Card(
              color: const Color(0xFF1E293B),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.person_rounded, color: Colors.amber, size: 28),
                        SizedBox(width: 8),
                        Text(
                          'Student Details (OOP Class)',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                    const Divider(color: Colors.white24, height: 20),
                    Text('Name: ${currentStudent.name}', style: const TextStyle(color: Colors.white70, fontSize: 14)),
                    Text('Branch: ${currentStudent.branch}', style: const TextStyle(color: Colors.white70, fontSize: 14)),
                    Text('CGPA: ${currentStudent.cgpa}', style: const TextStyle(color: Colors.white70, fontSize: 14)),
                    Text('Grade Status: ${currentStudent.getGrade()}', style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 14)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'List Iteration & Control Flow:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
            ),
            const SizedBox(height: 10),

            // Dart List & Loop Iteration Display
            ...subjects.map((sub) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.book_rounded, color: Color(0xFF0284C7)),
                title: Text(sub),
              ),
            )),
          ],
        ),
      ),
    );
  }
}