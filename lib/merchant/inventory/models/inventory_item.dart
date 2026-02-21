class InventoryItem {
  final String id;
  final String name;
  final double price;
  int stock;
  final String category;

  InventoryItem({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.category,
  });
}
