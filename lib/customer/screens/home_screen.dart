import 'package:flutter/material.dart';
import 'package:baddikottu_app/customer/widgets/custom_appbar.dart';
import 'package:baddikottu_app/customer/widgets/custom_search_bar.dart';
import 'package:baddikottu_app/customer/widgets/category_list.dart';
import 'package:baddikottu_app/customer/widgets/product_card.dart';
import 'package:baddikottu_app/customer/models/product.dart';
import 'package:baddikottu_app/customer/models/cart_model.dart';
import 'package:baddikottu_app/customer/screens/cart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = Product.sampleList();

    return Scaffold(
      appBar: const CustomAppBar(title: 'Baddikottu'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Local Kirana Mart', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          const CustomSearchBar(),
          const SizedBox(height: 12),
          const CategoryList(),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.67,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, i) => ProductCard(product: products[i]),
            ),
          ),
        ]),
      ),

      // floating cart on bottom-right (matches your screenshots)
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF4A46E8),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(Icons.shopping_cart_outlined, color: Colors.white),
            // small badge dot (dynamic)
            if (CartModel.totalItems > 0)
              Positioned(
                right: -2,
                top: -2,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
