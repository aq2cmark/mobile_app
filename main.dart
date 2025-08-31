import 'package:personal/navbar.dart';
import 'package:personal/forgot.dart';
import 'package:personal/login.dart';
import 'package:personal/register.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/forgot': (context) => const ForgotScreen(),
        '/navbar': (context) => const NavBar(),
      },
    );
  }
}
