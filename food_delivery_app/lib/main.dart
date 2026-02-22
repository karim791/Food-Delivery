import 'package:flutter/material.dart';
import 'package:food_delivery_app/pages/bottom_navigation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.deepOrangeAccent,
        primarySwatch: Colors.deepOrange,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        dividerTheme: DividerThemeData(
          thickness: 2,
          indent: 10.0,
          endIndent: 10.0,
        ),
      ),
      home: const BottomNavigation(),
    );
  }
}
