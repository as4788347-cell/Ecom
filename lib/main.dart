import 'package:flutter/material.dart';
import 'splash_screen.dart'; // Correct import path

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Meesho',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF0096A5),
      ),
      home: const SplashScreen(),
    );
  }
}
