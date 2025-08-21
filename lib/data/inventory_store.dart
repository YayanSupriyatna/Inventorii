import '../models/inventory_item.dart';

class InventoryStore {
  InventoryStore._();
  static final InventoryStore instance = InventoryStore._();

  final List<InventoryItem> _items = [
    InventoryItem(id: '001', name: 'Laptop Lenovo', category: 'Computer', stock: 5),
    InventoryItem(id: '002', name: 'Logitech Mouse', category: 'Mouse', stock: 20),
    InventoryItem(id: '003', name: 'Epson Printer', category: 'Printer', stock: 3),
  ];

  List<InventoryItem> all([String? q]) {
    if (q == null || q.trim().isEmpty) return List.unmodifiable(_items);
    final query = q.toLowerCase();
    return _items.where((e) =>
      e.name.toLowerCase().contains(query) ||
      e.id.toLowerCase().contains(query) ||
      e.category.toLowerCase().contains(query)
    ).toList(growable: false);
  }

  void add(InventoryItem item) {
    _items.insert(0, item);
  }

  void update(InventoryItem item) {
    final idx = _items.indexWhere((e) => e.id == item.id);
    if (idx != -1) _items[idx] = item;
  }

  void deleteById(String id) {
    _items.removeWhere((e) => e.id == id);
  }

  String nextId() {
    final nums = _items.map((e) => int.tryParse(e.id) ?? 0).toList();
    final next = nums.isEmpty ? 1 : (nums.reduce((a, b) => a > b ? a : b) + 1);
    return next.toString().padLeft(3, '0');
  }
}
