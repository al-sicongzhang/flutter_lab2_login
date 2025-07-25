class ToDoItem {
  final int? id;
  final String name;
  final int quantity;

  ToDoItem({this.id, required this.name, required this.quantity});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
    };
  }

  factory ToDoItem.fromMap(Map<String, dynamic> map) {
    return ToDoItem(
      id: map['id'],
      name: map['name'],
      quantity: map['quantity'],
    );
  }
}
