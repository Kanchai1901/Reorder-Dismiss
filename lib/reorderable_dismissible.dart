import 'dart:io';

import 'package:flutter/material.dart';
import '../models/task.dart';

class ReorderableDismissibleList extends StatefulWidget {
  const ReorderableDismissibleList({super.key});

  @override
  State<ReorderableDismissibleList> createState() =>
      _ReorderableDismissibleListState();
}

class _ReorderableDismissibleListState
    extends State<ReorderableDismissibleList> {
  final List<Task> _tasks = [
    Task(
      id: 'p1',
      title: 'Mewtwo',
      description: 'Rank 1',
      imagePath: 'assets/1.jpg',
    ),
    Task(
      id: 'p2',
      title: 'Lugia',
      description: 'Rank 2',
      imagePath: 'assets/2.jpg',
    ),
    Task(
      id: 'p3',
      title: 'Ho-Oh',
      description: 'Rank 3',
      imagePath: 'assets/3.jpg',
    ),
    Task(
      id: 'p4',
      title: 'Kyogre',
      description: 'Rank 4',
      imagePath: 'assets/4.jpg',
    ),
    Task(
      id: 'p5',
      title: 'Groudon',
      description: 'Rank 5',
      imagePath: 'assets/5.jpg',
    ),
    Task(
      id: 'p6',
      title: 'Rayquaza',
      description: 'Rank 6',
      imagePath: 'assets/6.jpg',
    ),
    Task(
      id: 'p7',
      title: 'Palkia',
      description: 'Rank 7',
      imagePath: 'assets/7.jpg',
    ),
    Task(
      id: 'p8',
      title: 'Dialga',
      description: 'Rank 8',
      imagePath: 'assets/8.jpg',
    ),
    Task(
      id: 'p9',
      title: 'Giratina',
      description: 'Rank 9',
      imagePath: 'assets/9.jpg',
    ),
    Task(
      id: 'p10',
      title: 'Reshiram',
      description: 'Rank 10',
      imagePath: 'assets/10.jpg',
    ),
  ];

  VoidCallback? get _addTask => null;

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final task = _tasks.removeAt(oldIndex);
      _tasks.insert(newIndex, task);
    });
  }

  void _onDismissed(int index) {
    final task = _tasks[index];
    setState(() {
      _tasks.removeAt(index);
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Deleted ${task.title}')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokemon Raririty Tier List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addTask,
            tooltip: 'เพิ่ม Task',
          ),
        ],
      ),
      body: ReorderableListView.builder(
        padding: const EdgeInsets.all(16),
        buildDefaultDragHandles: false,
        itemCount: _tasks.length,
        onReorder: _onReorder,

        itemBuilder: (context, index) {
          final task = _tasks[index];

          // Key ต้องอยู่ที่ Dismissible (outermost widget)
          return Dismissible(
            key: ValueKey(task.id),
            direction: DismissDirection.endToStart,

            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.delete, color: Colors.white),
            ),

            onDismissed: (_) => _onDismissed(index),

            child: Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                // Custom drag handle ด้านซ้าย
                leading: ReorderableDragStartListener(
                  index: index,
                  child: const Icon(Icons.drag_handle),
                ),
                title: Row(
                  children: [
                    if (task.imagePath.isNotEmpty) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Builder(
                          builder: (context) {
                            try {
                              final file = File(task.imagePath);
                              if (file.existsSync()) {
                                return Image.file(
                                  file,
                                  width: 44,
                                  height: 44,
                                  fit: BoxFit.cover,
                                );
                              }
                            } catch (_) {}
                            return Image.asset(
                              task.imagePath,
                              width: 44,
                              height: 44,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                    width: 44,
                                    height: 44,
                                    color: Colors.grey.shade200,
                                    child: const Icon(
                                      Icons.broken_image,
                                      size: 20,
                                    ),
                                  ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(child: Text(task.title)),
                  ],
                ),
                subtitle: Text(task.description),
                trailing: IconButton(
                  icon: Icon(
                    task.isLiked ? Icons.favorite : Icons.favorite_border,
                    color: task.isLiked ? Colors.red : null,
                  ),
                  onPressed: () {
                    setState(() {
                      task.isLiked = !task.isLiked;
                    });
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
