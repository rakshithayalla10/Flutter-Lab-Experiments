import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LabVM extends ChangeNotifier {
  final List<Map<String, dynamic>> items = [
    {'t': 'Exp 2(a): Basic Widgets', 'c': true},
    {'t': 'Exp 2(b): Layouts', 'c': true},
    {'t': 'Exp 3(a): Responsive UI', 'c': true},
    {'t': 'Exp 3(b): Media Queries', 'c': true},
    {'t': 'Exp 4(a): Navigator', 'c': true},
    {'t': 'Exp 4(b): Named Routes', 'c': true},
    {'t': 'Exp 5(a): Stateful/Stateless', 'c': true},
    {'t': 'Exp 5(b): Provider & MVVM', 'c': false},
  ];
  int get done => items.where((e) => e['c'] == true).length;
  void toggle(int i) { items[i]['c'] = !items[i]['c']; notifyListeners(); }
  void reset() { for (var e in items) { e['c'] = false; } notifyListeners(); }
}

class Exp5B extends StatelessWidget {
  const Exp5B({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LabVM(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Exp 5(b): Provider & MVVM'), backgroundColor: Colors.teal, foregroundColor: Colors.white, centerTitle: true),
        body: Consumer<LabVM>(
          builder: (ctx, vm, _) => Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Card(child: ListTile(leading: const CircleAvatar(backgroundColor: Colors.teal, child: Icon(Icons.architecture, color: Colors.white)), title: const Text('Rakshitha - Lab Progress', style: TextStyle(fontWeight: FontWeight.bold)), subtitle: Text('Completed: ${vm.done} / ${vm.items.length}'))),
                Expanded(child: ListView.builder(itemCount: vm.items.length, itemBuilder: (c, i) => CheckboxListTile(title: Text(vm.items[i]['t'], style: TextStyle(decoration: vm.items[i]['c'] ? TextDecoration.lineThrough : null)), value: vm.items[i]['c'], activeColor: Colors.teal, onChanged: (_) => vm.toggle(i)))),
                OutlinedButton.icon(onPressed: () => vm.reset(), icon: const Icon(Icons.refresh), label: const Text('Reset Checklist')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}