import 'package:flutter/material.dart';
import 'screens/welcome_page.dart';

void main() {
  runApp(const InventITApp());
}

class InventITApp extends StatelessWidget {
  const InventITApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InventIT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const WelcomePage(),
    );
  }
}
  