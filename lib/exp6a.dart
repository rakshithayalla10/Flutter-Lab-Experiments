import 'package:flutter/material.dart';

class CustomMetricCard extends StatelessWidget {
  final String title, value, status;
  final IconData icon;
  final List<Color> colors;
  final VoidCallback onTap;
  const CustomMetricCard({super.key, required this.title, required this.value, required this.status, required this.icon, required this.colors, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), gradient: LinearGradient(colors: colors)),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(backgroundColor: Colors.white24, child: Icon(icon, color: Colors.white)),
        title: Text(title.toUpperCase(), style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold)),
        subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          Text(status, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ]),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16),
      ),
    );
  }
}

class Exp6AScreen extends StatelessWidget {
  const Exp6AScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exp 6(a): Custom Widgets'), backgroundColor: const Color(0xFF1E293B), foregroundColor: Colors.white),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CustomMetricCard(title: 'Analytics Overview', value: '98.5% Accuracy', status: 'Model updated 2 mins ago', icon: Icons.analytics, colors: const [Color(0xFF6366F1), Color(0xFF4F46E5)], onTap: () {}),
          CustomMetricCard(title: 'Security Engine', value: '256-bit AES Active', status: 'No vulnerabilities detected', icon: Icons.shield, colors: const [Color(0xFF0EA5E9), Color(0xFF0284C7)], onTap: () {}),
          CustomMetricCard(title: 'System Performance', value: '60 FPS Smooth', status: 'Optimal rendering latency', icon: Icons.speed, colors: const [Color(0xFF10B981), Color(0xFF059669)], onTap: () {}),
        ],
      ),
    );
  }
}