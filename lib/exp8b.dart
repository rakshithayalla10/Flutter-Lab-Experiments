import 'package:flutter/material.dart';

class Exp8BScreen extends StatefulWidget {
  const Exp8BScreen({super.key});
  @override
  State<Exp8BScreen> createState() => _Exp8BScreenState();
}

class _Exp8BScreenState extends State<Exp8BScreen> {
  bool _toggled = true;
  double _opacity = 1.0, _angle = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(title: const Text('Exp 8(b): Advanced Fade & Slide'), backgroundColor: const Color(0xFF1E293B), foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            AnimatedAlign(
              alignment: _toggled ? Alignment.centerLeft : Alignment.centerRight,
              duration: const Duration(milliseconds: 700),
              curve: Curves.elasticOut,
              child: AnimatedOpacity(
                opacity: _opacity,
                duration: const Duration(milliseconds: 500),
                child: Transform.rotate(
                  angle: _angle,
                  child: Container(
                    width: 200, padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: _toggled ? Colors.pink : Colors.cyan, borderRadius: BorderRadius.circular(20)),
                    child: Column(children: [
                      AnimatedScale(scale: _toggled ? 1.1 : 0.9, duration: const Duration(milliseconds: 500), child: const Icon(Icons.auto_awesome_motion, color: Colors.white, size: 40)),
                      Text(_toggled ? 'Position A' : 'Position B', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text('Opacity: ${(_opacity * 100).toInt()}%', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                    ]),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFEC4899), foregroundColor: Colors.white), onPressed: () => setState(() { _toggled = !_toggled; _angle += 0.5; }), icon: const Icon(Icons.swap_horiz), label: const Text('Trigger Slide & Rotation')),
            Row(children: [const Text('Fade:', style: TextStyle(color: Colors.white)), Expanded(child: Slider(value: _opacity, min: 0.1, max: 1.0, activeColor: const Color(0xFFEC4899), onChanged: (v) => setState(() => _opacity = v)))]),
          ],
        ),
      ),
    );
  }
}