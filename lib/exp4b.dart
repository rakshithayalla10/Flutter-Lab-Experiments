import 'package:flutter/material.dart';

class Exp4BHome extends StatelessWidget {
  const Exp4BHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/profile': (context) => const ScreenView(title: 'Profile', route: '/profile', color: Colors.indigo, icon: Icons.badge),
        '/settings': (context) => const ScreenView(title: 'Settings', route: '/settings', color: Colors.teal, icon: Icons.tune),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exp 4(b): Named Routes'), backgroundColor: Colors.deepOrange, foregroundColor: Colors.white, centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Card(
              child: ListTile(
                leading: CircleAvatar(backgroundColor: Colors.deepOrange, child: Icon(Icons.route, color: Colors.white)),
                title: Text('Rakshitha', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Centralized Named Routing'),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/profile'), child: const Text('Go to Profile Page')),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/settings'), child: const Text('Go to Settings Page')),
          ],
        ),
      ),
    );
  }
}

class ScreenView extends StatelessWidget {
  final String title, route;
  final Color color;
  final IconData icon;
  const ScreenView({super.key, required this.title, required this.route, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: color, foregroundColor: Colors.white),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 40, backgroundColor: color, child: Icon(icon, size: 40, color: Colors.white)),
            const SizedBox(height: 12),
            const Text('Rakshitha', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text('Route: "$route"', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton.icon(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back), label: const Text('Pop Back to Home')),
          ],
        ),
      ),
    );
  }
}