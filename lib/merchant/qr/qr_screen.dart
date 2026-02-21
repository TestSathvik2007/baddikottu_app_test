import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class QrScreen extends StatelessWidget {
  const QrScreen({super.key});
  final String shopLink = "https://baddikottu.app/shop/your-shop-id";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 24),
          const Text(
            "Your Shop QR",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 32),
          Container(
            height: 200,
            width: 200,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(child: Text("QR Code")),
          ),
          const SizedBox(height: 24),
          const Text(
            "Customers can scan this QR\nor open your link to place orders.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Share.share(
                  "Order from my shop here:\n$shopLink",
                );
              },
              child: const Text("Share shop link"),
            ),
          ),
        ],
      ),
    );
  }
}
