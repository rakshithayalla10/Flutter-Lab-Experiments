import 'package:flutter/material.dart';

class Exp1AScreen extends StatelessWidget {
  const Exp1AScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Exp 1(a): Flutter & Dart Setup'),
        backgroundColor: const Color(0xFF0284C7),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Flutter SDK & Dart Setup Guide',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 16),
            _buildSetupStep(
              stepNum: '1',
              title: 'Download Flutter SDK',
              desc: 'Extracted Flutter SDK to C:\\src\\flutter and updated System PATH.',
              icon: Icons.download_rounded,
            ),
            _buildSetupStep(
              stepNum: '2',
              title: 'Run Flutter Doctor',
              desc: 'Executed "flutter doctor" command to verify licenses and dependencies.',
              icon: Icons.medical_services_rounded,
            ),
            _buildSetupStep(
              stepNum: '3',
              title: 'IDE & Plugin Integration',
              desc: 'Configured Android Studio with Flutter and Dart extensions.',
              icon: Icons.integration_instructions_rounded,
            ),
            _buildSetupStep(
              stepNum: '4',
              title: 'Android Emulator Launch',
              desc: 'Created and launched Pixel 9a AVD instance.',
              icon: Icons.phone_android_rounded,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSetupStep({
    required String stepNum,
    required String title,
    required String desc,
    required IconData icon,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF0284C7),
          child: Text(stepNum, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(desc),
        trailing: Icon(icon, color: const Color(0xFF0284C7)),
      ),
    );
  }
}