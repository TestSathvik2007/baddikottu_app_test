import 'package:flutter/material.dart';
import 'package:baddikottu_app/customer/widgets/custom_appbar.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(title: 'My Orders'),
      body: Center(child: Text('No orders yet', style: TextStyle(color: Colors.grey))),
    );
  }
}
