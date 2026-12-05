import 'package:flutter/material.dart';

class Exp8AScreen extends StatefulWidget {
  const Exp8AScreen({super.key});
  @override
  State<Exp8AScreen> createState() => _Exp8AScreenState();
}

class _Exp8AScreenState extends State<Exp8AScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _pulse;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(duration: const Duration(milliseconds: 1200), vsync: this)..repeat(reverse: true);
    _pulse = Tween<double>(begin: 0.95, end: 1.15).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030712),
      appBar: AppBar(title: const Text('Exp 8(a): Animations'), backgroundColor: const Color(0xFF0F172A), foregroundColor: Colors.white),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              GestureDetector(
                onTap: () => setState(() => _isOpen = !_isOpen),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 700),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(color: _isOpen ? const Color(0xFF4C1D95) : const Color(0xFF1E1B4B), borderRadius: BorderRadius.circular(24)),
                  child: Column(
                    children: [
                      ScaleTransition(scale: _pulse, child: CircleAvatar(radius: 30, backgroundColor: const Color(0xFFF43F5E), child: Icon(_isOpen ? Icons.favorite : Icons.mark_email_unread, color: Colors.white))),
                      const SizedBox(height: 16),
                      AnimatedSwitcher(duration: const Duration(milliseconds: 400), child: Text(_isOpen ? 'Dear Ravi Nanna ❤️' : 'Tap to Reveal Letter ✉️', key: ValueKey(_isOpen), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white))),
                      const SizedBox(height: 12),
                      AnimatedCrossFade(
                        firstChild: const Text('Naa prathi vijayaniki, dhairyaniki moolakaranam meeru... Love you so much Nanna! 💖', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 14)),
                        secondChild: const Text('A heartfelt message is waiting inside...', style: TextStyle(color: Colors.white38, fontSize: 12)),
                        crossFadeState: _isOpen ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                        duration: const Duration(milliseconds: 500),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE11D48), foregroundColor: Colors.white), onPressed: () => setState(() => _isOpen = !_isOpen), icon: Icon(_isOpen ? Icons.close : Icons.favorite), label: Text(_isOpen ? 'Close Letter' : 'Open Love Letter')),
            ],
          ),
        ),
      ),
    );
  }
}