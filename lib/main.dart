import 'package:flutter/material.dart';
import 'telas/home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hábitos',
      home: HomePage(),
    );
  }
}