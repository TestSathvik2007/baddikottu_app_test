import 'package:flutter/material.dart';
import 'inventory/screens/inventory_screen.dart';
import 'orders/orders_screen.dart';
import 'qr/qr_screen.dart';

class MerchantHomeScreen extends StatefulWidget {
  const MerchantHomeScreen({super.key});

  @override
  State<MerchantHomeScreen> createState() => _MerchantHomeScreenState();
}

class _MerchantHomeScreenState extends State<MerchantHomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final GlobalKey<State<OrdersScreen>> ordersKey =
      GlobalKey<State<OrdersScreen>>();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('baddikottu'),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          onTap: (index) {
            // Orders tab index = 1
            if (index == 1) {
              (ordersKey.currentState as OrdersScreenState?)?.resetSelection();
            }
          },
          tabs: const [
            Tab(text: 'Inventory'),
            Tab(text: 'Orders'),
            Tab(text: 'QR'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          const InventoryScreen(),
          OrdersScreen(key: ordersKey),
          const QrScreen(),
        ],
      ),
    );
  }
}
