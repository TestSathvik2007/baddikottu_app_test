import 'package:flutter/material.dart';
import 'package:baddikottu_app/customer/widgets/custom_appbar.dart';
import 'package:baddikottu_app/customer/models/cart_model.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final items = CartModel.items;
    final total = CartModel.totalPrice;

    return Scaffold(
      appBar: const CustomAppBar(title: 'My Cart'),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('Your cart is empty', style: TextStyle(color: Colors.grey)))
                : ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, idx) {
                final it = items[idx];
                return ListTile(
                  leading: Image.network(it['image'], width: 56, height: 56, fit: BoxFit.cover),
                  title: Text(it['name']),
                  subtitle: Text('₹${it['price']} × ${it['quantity']}'),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(icon: const Icon(Icons.remove), onPressed: () { CartModel.decreaseQuantity(it['name']); refresh(); }),
                    Text('${it['quantity']}'),
                    IconButton(icon: const Icon(Icons.add), onPressed: () { CartModel.increaseQuantity(it['name']); refresh(); }),
                  ]),
                );
              },
            ),
          ),
          const Divider(),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Total', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('₹${total.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
          ]),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: items.isEmpty ? null : () { CartModel.clearCart(); refresh(); },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4A46E8), padding: const EdgeInsets.symmetric(vertical: 14)),
              child: const Text('Checkout', style: TextStyle(color: Colors.white)),
            ),
          ),
        ]),
      ),
    );
  }
}
