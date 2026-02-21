import 'package:baddikottu_app/merchant/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'merchant/auth/login_screen.dart';

void main() {
  runApp(const MerchantApp());
}

class MerchantApp extends StatelessWidget {
  const MerchantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
