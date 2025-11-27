import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(MacrosApp());

class MacrosApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Macro Calculator',
      theme: ThemeData(primarySwatch: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}