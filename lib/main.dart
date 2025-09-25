import 'package:flutter/material.dart';
import 'package:to_do_app_v2/screens/home_screen.dart';
import 'package:to_do_app_v2/screens/login_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/login': (context) =>const LoginScreen(),
        '/home': (context) => const HomeScreen(),
      },
      home:const LoginScreen(),
    );
  }
}
