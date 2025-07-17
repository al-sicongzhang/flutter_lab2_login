import 'package:flutter/material.dart';
import 'DatabaseHelper.dart';

class ListPage extends StatefulWidget {
  const ListPage({Key? key}) : super(key: key);

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  final TextEditingController _itemController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();

  final List<Map<String, dynamic>> _items = [];

  void _addItem() async {
    String item = _itemController.text.trim();
    String quantityText = _quantityController.text.trim();

    if (item.isNotEmpty && quantityText.isNotEmpty) {
      int? quantity = int.tryParse(quantityText);
      if (quantity != null) {
        await DatabaseHelper.instance.insertItem({
          'name': item,
          'quantity': quantity,
        });

        _loadItemsFromDB();

        _itemController.clear();
        _quantityController.clear();
      }
    }
  }
  void _loadItemsFromDB() async {
    final data = await DatabaseHelper.instance.getItems();
    setState(() {
      _items.clear();
      _items.addAll(data);
    });
  }
  @override
  void initState() {
    super.initState();
    _loadItemsFromDB();
  }
  void _removeItem(int index) async {
    int id = _items[index]['id'];

    await DatabaseHelper.instance.deleteItem(id);

    _loadItemsFromDB();
  }

  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Delete'),
        content: const Text('Are you sure you want to delete this item?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () {
              _removeItem(index);
              Navigator.pop(context);
            },
            child: const Text('Yes'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shopping List')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _itemController,
                    decoration: const InputDecoration(
                      hintText: 'Type the item here',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: 'Type the quantity here',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addItem,
                  child: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _items.isEmpty
                  ? const Center(child: Text('There are no items in the list.'))
                  : ListView.builder(
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return GestureDetector(
                    onLongPress: () => _confirmDelete(index),
                    child: ListTile(
                      title: Text('${index + 1}: ${item['name']}'),
                      trailing: Text('quantity: ${item['quantity']}'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
