import 'dart:async';
import 'package:flutter/material.dart';
import 'package:baddikottu_app/customer/screens/main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 1400), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Baddikottu',
              style: TextStyle(
                color: Color(0xFF4A46E8),
                fontSize: 34,
                fontWeight: FontWeight.bold,
              )),
          SizedBox(height: 18),
          SizedBox(width: 36, height: 36, child: CircularProgressIndicator(strokeWidth: 2.6, color: Color(0xFF4A46E8))),
        ]),
      ),
    );
  }
}
