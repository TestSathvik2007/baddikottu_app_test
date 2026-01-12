import 'package:flutter/material.dart';
import 'inventory/screens/inventory_screen.dart';
import 'orders/orders_screen.dart';
import 'qr/qr_screen.dart';

class MerchantHomeScreen extends StatelessWidget {
  const MerchantHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      initialIndex: 0, // Inventory by default
      child: Scaffold(
        appBar: AppBar(
          title: const Text('baddikottu'),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Inventory'),
              Tab(text: 'Orders'),
              Tab(text: 'QR'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [InventoryScreen(), OrdersScreen(), QrScreen()],
        ),
      ),
    );
  }
}
