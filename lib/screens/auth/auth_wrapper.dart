import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sports_connect_app/providers/auth_provider.dart';
import 'package:sports_connect_app/screens/auth/login_screen.dart';
import 'package:sports_connect_app/screens/home/main_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    
    if (authProvider.isAuthenticated) {
      return const MainScreen();
    } else {
      return const LoginScreen();
    }
  }
}