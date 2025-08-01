import 'package:flutter/material.dart';
import 'DatabaseHelper.dart';
import 'todo_item.dart';
import 'details_page.dart';

class ListPage extends StatefulWidget {
  const ListPage({Key? key}) : super(key: key);

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  final TextEditingController _itemController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  List<ToDoItem> _items = [];
  ToDoItem? _selectedItem;

  @override
  void initState() {
    super.initState();
    _loadItemsFromDB();
  }

  void _loadItemsFromDB() async {
    final data = await DatabaseHelper.instance.getAllItems();
    setState(() {
      _items = data;
    });
  }

  void _addItem() async {
    String item = _itemController.text.trim();
    String quantityText = _quantityController.text.trim();

    if (item.isNotEmpty && quantityText.isNotEmpty) {
      int? quantity = int.tryParse(quantityText);
      if (quantity != null) {
        final newItem = ToDoItem(name: item, quantity: quantity);
        await DatabaseHelper.instance.insertItem(newItem);
        _itemController.clear();
        _quantityController.clear();
        _loadItemsFromDB();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWideScreen = MediaQuery.of(context).size.width > 600;

    Widget listView = _items.isEmpty
        ? const Center(child: Text('There are no items in the list.'))
        : ListView.builder(
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        return ListTile(
          title: Text('${index + 1}: ${item.name}'),
          subtitle: Text('Quantity: ${item.quantity}'),
          onTap: () {
            if (isWideScreen) {
              setState(() {
                _selectedItem = item;
              });
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailsPage(
                    item: item,
                    isWideScreen: false,
                    onClose: () {
                      Navigator.pop(context);
                    },
                    onDelete: () async {
                      await DatabaseHelper.instance.deleteItem(item.id!);
                      Navigator.pop(context);
                      _loadItemsFromDB();
                    },
                  ),
                ),
              );
            }
          },
        );
      },
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Shopping List')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Input Row
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _itemController,
                    decoration: const InputDecoration(hintText: 'Type the item here'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(hintText: 'Type the quantity here'),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _addItem, child: const Text('Add')),
              ],
            ),
            const SizedBox(height: 16),

            // Responsive Layout
            Expanded(
              child: isWideScreen
                  ? Row(
                children: [
                  Expanded(child: listView),
                  const VerticalDivider(),
                  Expanded(
                    child: _selectedItem == null
                        ? const Center(child: Text('Select an item to view details'))
                        : DetailsPage(
                      item: _selectedItem!,
                      isWideScreen: true,
                      onClose: () {
                        setState(() {
                          _selectedItem = null;
                        });
                      },
                      onDelete: () async {
                        await DatabaseHelper.instance.deleteItem(_selectedItem!.id!);
                        setState(() {
                          _selectedItem = null;
                        });
                        _loadItemsFromDB();
                      },
                    ),
                  )
                ],
              )
                  : listView,
            ),
          ],
        ),
      ),
    );
  }
}
