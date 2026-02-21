import 'package:flutter/material.dart';
import 'package:baddikottu_app/customer/models/product.dart';
import 'package:baddikottu_app/customer/models/cart_model.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)]),
      padding: const EdgeInsets.all(8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: Center(child: Image.network(product.image, fit: BoxFit.contain))),
        const SizedBox(height: 8),
        Text(product.name, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(product.price, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            CartModel.addItem({
              'name': product.name,
              'price': product.priceValue,
              'image': product.image
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${product.name} added'),
                duration: const Duration(milliseconds: 900),
                backgroundColor: const Color(0xFF4A46E8),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF4A46E8),
            foregroundColor: Colors.white,  // ensures text is visible
            minimumSize: const Size.fromHeight(38),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: const Text('Add', style: TextStyle(fontWeight: FontWeight.w600)),
        )

      ]),
    );
  }
}
