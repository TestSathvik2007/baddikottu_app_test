import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'inventory/screens/inventory_screen.dart';
import 'orders/orders_screen.dart';
import 'orders/providers/orders_provider.dart';
import 'qr/qr_screen.dart';

class MerchantHomeScreen extends ConsumerStatefulWidget {
  const MerchantHomeScreen({super.key});

  @override
  ConsumerState<MerchantHomeScreen> createState() =>
      _MerchantHomeScreenState();
}

class _MerchantHomeScreenState extends ConsumerState<MerchantHomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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
            // Clear any open order detail when switching away from Orders tab.
            if (index == 1) {
              ref.read(ordersProvider.notifier).clearSelection();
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
        children: const [
          InventoryScreen(),
          OrdersScreen(),
          QrScreen(),
        ],
      ),
    );
  }
}