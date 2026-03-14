import 'package:flutter/foundation.dart';

class LoginViewModel extends ChangeNotifier {
  String _phoneNumber = '';

  String get phoneNumber => _phoneNumber;

  bool get canContinue => _phoneNumber.trim().isNotEmpty;

  void setPhoneNumber(String value) {
    final next = value;
    if (next == _phoneNumber) return;
    _phoneNumber = next;
    notifyListeners();
  }
}

