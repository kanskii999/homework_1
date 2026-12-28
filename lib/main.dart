import 'package:flutter/material.dart';
import 'package:homework_1/auth_screen.dart';

import 'menu_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(fontFamily: 'Montserrat'),
      home: const AuthScreen(),
    );
  }
}
