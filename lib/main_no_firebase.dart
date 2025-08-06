import 'package:flutter/material.dart';
import 'screens/main_navigation_screen.dart';
import 'screens/auth/sign_in_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sports Connect',
      theme: ThemeData(
        primarySwatch: Colors.green,
        fontFamily: 'Roboto',
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      home: MainNavigationScreen(), // Skip auth for demo
      routes: {
        '/signin': (context) => SignInScreen(),
        '/home': (context) => MainNavigationScreen(),
      },
    );
  }
}