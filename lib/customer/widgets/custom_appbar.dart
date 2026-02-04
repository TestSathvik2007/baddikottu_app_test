import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const CustomAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w700)),
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.white,
      actions: const [
        Padding(padding: EdgeInsets.only(right: 8.0), child: Icon(Icons.login, color: Colors.black)),
        Padding(padding: EdgeInsets.only(right: 12.0), child: Icon(Icons.shopping_cart_outlined, color: Colors.black)),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
