import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const AlaSuerteApp());
}

class AlaSuerteApp extends StatelessWidget {
  const AlaSuerteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
