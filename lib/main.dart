import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'main_merchant.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MerchantApp(),
    ),
  );
}