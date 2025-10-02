import 'package:flutter/material.dart';
import 'navigation.dart';

void main() {
  runApp(my_app());
}

class my_app extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Different Kinds of Coffee',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MainNavPage(),
    );
  }
}
