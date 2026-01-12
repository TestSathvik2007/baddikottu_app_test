import 'package:flutter/material.dart';
import '../models/inventory_item.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  String searchQuery = "";
  String selectedCategory = "All";

  final List<InventoryItem> items = [
    InventoryItem(
      id: '1',
      name: 'Tea',
      price: 10,
      stock: 50,
      category: 'Beverages',
    ),
    InventoryItem(
      id: '2',
      name: 'Coffee',
      price: 15,
      stock: 30,
      category: 'Beverages',
    ),
    InventoryItem(
      id: '3',
      name: 'Samosa',
      price: 20,
      stock: 25,
      category: 'Snacks',
    ),
  ];

  List<String> get categories {
    final Set<String> set = items.map<String>((e) => e.category).toSet();

    return ["All", ...set];
  }

  void _showNotepadSheet() {
    final textController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Add many items",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: textController,
                maxLines: 8,
                decoration: const InputDecoration(
                  hintText:
                      "Sugar, 45, 1kg\nMilk, 28, 500ml\nParle-G, 10, 1 pack",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "One item per line. Don’t worry about mistakes — you can edit later.",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (textController.text.trim().isEmpty) return;

                    final count = _parseAndAddItems(textController.text);
                    Navigator.pop(context);

                    if (count > 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("$count items added"),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                  child: const Text("Add items"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  int _parseAndAddItems(String input) {
    final lines = input.split('\n');
    int addedCount = 0;

    for (final line in lines) {
      final parts = line.split(',');

      if (parts.length < 2) continue;

      final name = parts[0].trim();
      final price = double.tryParse(parts[1].trim());

      if (name.isEmpty || price == null) continue;

      setState(() {
        items.add(
          InventoryItem(
            id: DateTime.now().toString(),
            name: name,
            price: price,
            stock: 1,
            category: "General",
          ),
        );
      });

      addedCount++;
    }

    return addedCount;
  }

  void _showAddOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.add),
                title: const Text("Add single item"),
                onTap: () {
                  Navigator.pop(context);
                  _showAddItemSheet(); // existing method
                },
              ),
              ListTile(
                leading: const Icon(Icons.list_alt),
                title: const Text("Add many items"),
                subtitle: const Text("Paste or type your list"),
                onTap: () {
                  Navigator.pop(context);
                  _showNotepadSheet();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAddItemSheet() {
    final nameController = TextEditingController();
    final priceController = TextEditingController();
    final stockController = TextEditingController();
    final categoryController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Add Item",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Item name"),
              ),
              TextField(
                controller: categoryController,
                decoration: const InputDecoration(
                  labelText: "Category (eg: Snacks, Dairy)",
                ),
              ),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Price"),
              ),
              TextField(
                controller: stockController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Stock"),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (nameController.text.isEmpty ||
                        priceController.text.isEmpty ||
                        stockController.text.isEmpty)
                      return;

                    setState(() {
                      items.add(
                        InventoryItem(
                          id: DateTime.now().toString(),
                          name: nameController.text,
                          price: double.parse(priceController.text),
                          stock: int.parse(stockController.text),
                          category: categoryController.text,
                        ),
                      );
                    });

                    Navigator.pop(context);
                  },
                  child: const Text("Save Item"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleItems = items.where((item) {
      final matchesSearch = item.name.toLowerCase().contains(searchQuery);

      final matchesCategory =
          selectedCategory == "All" || item.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddOptions,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search items",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value.toLowerCase();
                });
              },
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = category == selectedCategory;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: visibleItems.length,
              itemBuilder: (context, index) {
                final item = visibleItems[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  color: item.stock <= 5 ? Colors.red.shade50 : null,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text("₹${item.price}"),
                          ],
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () {
                                setState(() {
                                  if (item.stock > 0) item.stock--;
                                });
                              },
                            ),
                            Text(
                              item.stock.toString(),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: item.stock <= 5
                                    ? Colors.red
                                    : Colors.black,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () {
                                setState(() {
                                  item.stock++;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
