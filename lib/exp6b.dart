import 'package:flutter/material.dart';

class Exp6BScreen extends StatelessWidget {
  const Exp6BScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        textTheme: const TextTheme(headlineMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal)),
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text('Exp 6(b): Themes & Styling'), backgroundColor: Colors.teal, foregroundColor: Colors.white),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Builder(builder: (context) => Text('Custom Styled Header', style: Theme.of(context).textTheme.headlineMedium)),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.teal.shade50,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.teal, width: 2),
                    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(2, 4))],
                  ),
                  child: const Text('This box uses custom Box Decoration styling including shadows, borders, and background color.', textAlign: TextAlign.center),
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                  onPressed: () {},
                  child: const Text('Styled Button of Rakshitha'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}