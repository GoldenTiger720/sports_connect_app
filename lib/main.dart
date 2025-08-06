import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/mock_auth_service.dart';
import 'screens/auth/sign_in_screen.dart';
import 'screens/main_navigation_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<MockAuthService>(create: (_) => MockAuthService()),
      ],
      child: MaterialApp(
        title: 'Sports Connect',
        theme: ThemeData(
          primarySwatch: Colors.green,
          fontFamily: 'Roboto',
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        debugShowCheckedModeBanner: false,
        home: SignInScreen(),
        routes: {
          '/signin': (context) => SignInScreen(),
          '/home': (context) => MainNavigationScreen(),
        },
      ),
    );
  }
}
