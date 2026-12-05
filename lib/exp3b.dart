import 'package:flutter/material.dart';

class Exp3B extends StatelessWidget {
  const Exp3B({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final Orientation orientation = MediaQuery.of(context).orientation;
    final double ratio = MediaQuery.of(context).devicePixelRatio;
    bool isPortrait = orientation == Orientation.portrait;

    final tiles = [
      _buildTile('Screen Width', '${size.width.toInt()} px', Icons.swap_horiz, Colors.purple),
      _buildTile('Screen Height', '${size.height.toInt()} px', Icons.swap_vert, Colors.deepPurple),
      _buildTile('Orientation', orientation.name.toUpperCase(), Icons.screen_rotation, Colors.indigo),
      _buildTile('Device Pixel Ratio', ratio.toStringAsFixed(2), Icons.aspect_ratio, Colors.blue),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Exp 3(b): Media Queries'), backgroundColor: Colors.purple, foregroundColor: Colors.white, centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(children: [
                  CircleAvatar(radius: 36, backgroundColor: Colors.purple.shade100, child: const Icon(Icons.developer_mode, size: 40, color: Colors.purple)),
                  const SizedBox(height: 8),
                  const Text('Rakshitha', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text('Media Query Screen Analytics', style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                ]),
              ),
            ),
            const SizedBox(height: 16),
            if (isPortrait) ...tiles.map((t) => Padding(padding: const EdgeInsets.only(bottom: 10), child: t))
            else Column(children: [
              Row(children: [Expanded(child: tiles[0]), const SizedBox(width: 10), Expanded(child: tiles[1])]),
              const SizedBox(height: 10),
              Row(children: [Expanded(child: tiles[2]), const SizedBox(width: 10), Expanded(child: tiles[3])]),
            ]),
          ],
        ),
      ),
    );
  }

  static Widget _buildTile(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(12), border: Border.all(color: color.withOpacity(0.3))),
      child: Row(children: [
        CircleAvatar(backgroundColor: color.withOpacity(0.15), child: Icon(icon, color: color, size: 20)),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: TextStyle(fontSize: 11, color: Colors.grey.shade700)),
          Text(value, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: color)),
        ]),
      ]),
    );
  }
}