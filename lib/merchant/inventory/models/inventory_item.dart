class InventoryItem {
  final String id;
  final String name;
  final double price;
  final int stock;
  final String category;

  const InventoryItem({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.category,
  });

  InventoryItem copyWith({
    String? id,
    String? name,
    double? price,
    int? stock,
    String? category,
  }) {
    return InventoryItem(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      category: category ?? this.category,
    );
  }
}