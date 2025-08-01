import 'package:flutter/material.dart';
import 'todo_item.dart';
import 'DatabaseHelper.dart';

class DetailsPage extends StatelessWidget {
  final ToDoItem item;
  final bool isWideScreen;
  final VoidCallback onClose;
  final VoidCallback onDelete;

  const DetailsPage({
    Key? key,
    required this.item,
    required this.isWideScreen,
    required this.onClose,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Item Name: ${item.name}', style: const TextStyle(fontSize: 18)),
            Text('Quantity: ${item.quantity}'),
            Text('Database ID: ${item.id ?? "N/A"}'),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: onDelete,
                  child: const Text('Delete'),
                ),
                ElevatedButton(
                  onPressed: onClose,
                  child: const Text('Close'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
