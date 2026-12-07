import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'REST API (DIO)',
      theme: ThemeData(
        useMaterial3: false,
        primarySwatch: Colors.cyan,
        appBarTheme: const AppBarTheme(backgroundColor: Colors.cyan),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.cyan,
            foregroundColor: Colors.black,
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}