import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'merchant/merchant_home_screen.dart';

void main() {
  runApp(
    // ProviderScope must wrap the entire app — this is the Riverpod equivalent
    // of placing InheritedWidgets at the root.
    const ProviderScope(
      child: MerchantApp(),
    ),
  );
}

class MerchantApp extends StatelessWidget {
  const MerchantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'baddikottu merchant',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MerchantHomeScreen(),
    );
  }
}