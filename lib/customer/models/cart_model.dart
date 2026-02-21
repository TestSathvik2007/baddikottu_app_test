class CartModel {
  static final List<Map<String, dynamic>> _items = [];

  static List<Map<String, dynamic>> get items => _items;

  static void addItem(Map<String, dynamic> product) {
    final idx = _items.indexWhere((p) => p['name'] == product['name']);
    if (idx >= 0) {
      _items[idx]['quantity'] += 1;
    } else {
      _items.add({...product, 'quantity': 1});
    }
  }

  static void removeItem(String name) => _items.removeWhere((p) => p['name'] == name);

  static void increaseQuantity(String name) {
    final idx = _items.indexWhere((p) => p['name'] == name);
    if (idx >= 0) _items[idx]['quantity'] += 1;
  }

  static void decreaseQuantity(String name) {
    final idx = _items.indexWhere((p) => p['name'] == name);
    if (idx >= 0) {
      if (_items[idx]['quantity'] > 1) _items[idx]['quantity'] -= 1;
      else removeItem(name);
    }
  }

  static double get totalPrice {
    double t = 0;
    for (var p in _items) t += (p['price'] as num) * (p['quantity'] as int);
    return t;
  }

  static int get totalItems {
    int s = 0;
    for (var p in _items) s += (p['quantity'] as int);
    return s;
  }

  static void clearCart() => _items.clear();
}
