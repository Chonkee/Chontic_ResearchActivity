import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class CycleItem {
  String title;
  String description;
  bool completed;

  CycleItem({required this.title, required this.description, this.completed = false});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'List Cycle App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CycleItem> items = [
    CycleItem(title: "Wash dishes", description: "I need to wash the dishes before our lunch", completed: false),
    CycleItem(title: "Wash clothes", description: "Put my dirty clothes to the washing machine", completed: false),
    CycleItem(title: "Assignments", description: "Finish my assignments for tomorrow", completed: false),
  ];

  void _markCompleted(int index) {
    setState(() {
      items[index].completed = true;
    });
  }

  void _deleteItem(int index) {
    setState(() {
      items.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Cycle')),
      body: items.isEmpty
          ? const Center(child: Text('No items left!'))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (ctx, idx) {
                return CycleListItem(
                  item: items[idx],
                  onMarkCompleted: () => _markCompleted(idx),
                  onDelete: () => _deleteItem(idx),
                );
              },
            ),
    );
  }
}

class CycleListItem extends StatelessWidget {
  final CycleItem item;
  final VoidCallback onMarkCompleted;
  final VoidCallback onDelete;

  const CycleListItem({
    super.key,
    required this.item,
    required this.onMarkCompleted,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: item.completed ? Colors.green[100] : Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(
          item.title,
          style: TextStyle(
            decoration: item.completed ? TextDecoration.lineThrough : TextDecoration.none,
          ),
        ),
        subtitle: Text(item.description),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.check, color: Colors.green),
              onPressed: onMarkCompleted,
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
