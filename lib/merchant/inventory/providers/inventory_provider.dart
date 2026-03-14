import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/inventory_item.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

class InventoryState {
  final List<InventoryItem> items;
  final String searchQuery;
  final String selectedCategory;

  const InventoryState({
    required this.items,
    this.searchQuery = '',
    this.selectedCategory = 'All',
  });

  List<String> get categories {
    final set = items.map((e) => e.category).toSet();
    return ['All', ...set];
  }

  List<InventoryItem> get visibleItems => items.where((item) {
        final matchesSearch =
            item.name.toLowerCase().contains(searchQuery.toLowerCase());
        final matchesCategory =
            selectedCategory == 'All' || item.category == selectedCategory;
        return matchesSearch && matchesCategory;
      }).toList();

  InventoryState copyWith({
    List<InventoryItem>? items,
    String? searchQuery,
    String? selectedCategory,
  }) {
    return InventoryState(
      items: items ?? this.items,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

// ---------------------------------------------------------------------------
// Notifier
// ---------------------------------------------------------------------------

class InventoryNotifier extends StateNotifier<InventoryState> {
  InventoryNotifier()
      : super(InventoryState(
          items: [
            InventoryItem(
                id: '1',
                name: 'Tea',
                price: 10,
                stock: 50,
                category: 'Beverages'),
            InventoryItem(
                id: '2',
                name: 'Coffee',
                price: 15,
                stock: 30,
                category: 'Beverages'),
            InventoryItem(
                id: '3',
                name: 'Samosa',
                price: 20,
                stock: 25,
                category: 'Snacks'),
          ],
        ));

  // ── Search & filter ───────────────────────────────────────────────────────

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setCategory(String category) {
    state = state.copyWith(selectedCategory: category);
  }

  // ── Stock adjustments ─────────────────────────────────────────────────────

  void incrementStock(String id) {
    state = state.copyWith(
      items: state.items.map((item) {
        return item.id == id
            ? item.copyWith(stock: item.stock + 1)
            : item;
      }).toList(),
    );
  }

  void decrementStock(String id) {
    state = state.copyWith(
      items: state.items.map((item) {
        if (item.id != id || item.stock <= 0) return item;
        return item.copyWith(stock: item.stock - 1);
      }).toList(),
    );
  }

  // ── Add items ─────────────────────────────────────────────────────────────

  void addItem(InventoryItem item) {
    state = state.copyWith(items: [...state.items, item]);
  }

  /// Parses a multi-line notepad string ("name, price\n...") and adds valid
  /// entries. Returns the number of items that were successfully added.
  int addItemsFromText(String input) {
    final lines = input.split('\n');
    final newItems = <InventoryItem>[];

    for (final line in lines) {
      final parts = line.split(',');
      if (parts.length < 2) continue;

      final name = parts[0].trim();
      final price = double.tryParse(parts[1].trim());
      if (name.isEmpty || price == null) continue;

      newItems.add(InventoryItem(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: name,
        price: price,
        stock: 1,
        category: 'General',
      ));
    }

    if (newItems.isNotEmpty) {
      state = state.copyWith(items: [...state.items, ...newItems]);
    }
    return newItems.length;
  }
}

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

final inventoryProvider =
    StateNotifierProvider<InventoryNotifier, InventoryState>(
  (ref) => InventoryNotifier(),
);