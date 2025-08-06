import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool _isAuthenticated = false;
  String? _userType;
  Map<String, dynamic>? _userData;

  bool get isAuthenticated => _isAuthenticated;
  String? get userType => _userType;
  Map<String, dynamic>? get userData => _userData;

  Future<void> signIn(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    _isAuthenticated = true;
    _userType = 'player';
    _userData = {
      'name': 'John Doe',
      'email': email,
      'id': '123456',
    };
    notifyListeners();
  }

  Future<void> signUp(String email, String password, String userType, Map<String, dynamic> additionalData) async {
    await Future.delayed(const Duration(seconds: 1));
    _isAuthenticated = true;
    _userType = userType;
    _userData = {
      'email': email,
      'userType': userType,
      ...additionalData,
    };
    notifyListeners();
  }

  void signOut() {
    _isAuthenticated = false;
    _userType = null;
    _userData = null;
    notifyListeners();
  }
}