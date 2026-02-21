import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:baddikottu_app/customer/screens/splash_screen.dart';

void main() => runApp(const CustomerApp());

class CustomerApp extends StatelessWidget {
  const CustomerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Baddikottu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: ColorScheme.fromSwatch().copyWith(primary: const Color(0xFF4A46E8)),
      ),
      home: const SplashScreen(),
    );
  }
}
