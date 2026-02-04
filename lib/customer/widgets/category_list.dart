import 'package:flutter/material.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});
  @override
  Widget build(BuildContext context) {
    final cats = ['Vegetables', 'Fruits', 'Dairy', 'Bakery', 'Meat'];
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: cats.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final isActive = i == 0;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFF4A46E8) : Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(cats[i], style: TextStyle(color: isActive ? Colors.white : Colors.black87)),
          );
        },
      ),
    );
  }
}
