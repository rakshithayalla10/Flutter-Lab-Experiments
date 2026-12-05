import 'package:flutter/material.dart';

class Exp3A extends StatelessWidget {
  const Exp3A({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width; //
    final Orientation orientation = MediaQuery.of(context).orientation; //

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), //
      appBar: AppBar(title: const Text('Exp 3(a): Responsive UI'), backgroundColor: const Color(0xFF00897B), foregroundColor: Colors.white, centerTitle: true), //
      body: Padding(
        padding: const EdgeInsets.all(16.0), //
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12), //
              decoration: BoxDecoration(color: const Color(0xFFE0F2F1), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFB2DFDB))), //
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, //
                children: [
                  Text('Width: ${screenWidth.toInt()} px', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF004D40))), //
                  Text('Mode: ${orientation.name.toUpperCase()}', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF00897B))), //
                ],
              ),
            ),
            const SizedBox(height: 16), //
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return constraints.maxWidth > 600
                      ? GridView.count(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 3.5, children: _buildCards()) //
                      : ListView(children: _buildCards().expand((widget) => [widget, const SizedBox(height: 12)]).toList()..removeLast()); //
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildCards() {
    final items = [('Card 1', Icons.grid_view_rounded), ('Card 2', Icons.devices_rounded), ('Card 3', Icons.important_devices_rounded), ('Card 4', Icons.aspect_ratio_rounded)]; //
    return items.map((item) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14), //
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE2E8F0))), //
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFFE0F2F1), borderRadius: BorderRadius.circular(8)), child: Icon(item.$2, color: const Color(0xFF00897B), size: 22)), //
          const SizedBox(width: 16), //
          Expanded(child: Text('Rakshitha - ${item.$1}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600))), //
          const Icon(Icons.chevron_right_rounded, color: Colors.grey, size: 20), //
        ],
      ),
    )).toList();
  }
}