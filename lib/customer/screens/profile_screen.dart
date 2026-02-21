import 'package:flutter/material.dart';
import 'package:baddikottu_app/customer/widgets/custom_appbar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(title: 'Profile'),
      body: Center(child: Text('Profile page', style: TextStyle(color: Colors.grey))),
    );
  }
}
