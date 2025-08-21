class InventoryItem {
  final String id;
  String name;
  String category;
  int stock;
  String? photoPath;

  InventoryItem({
    required this.id,
    required this.name,
    required this.category,
    required this.stock,
    this.photoPath,
  });

  InventoryItem copyWith({
    String? id,
    String? name,
    String? category,
    int? stock,
    String? photoPath,
  }) {
    return InventoryItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      stock: stock ?? this.stock,
      photoPath: photoPath ?? this.photoPath,
    );
  }
}
