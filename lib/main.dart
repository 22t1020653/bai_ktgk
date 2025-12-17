
import 'package:flutter/material.dart';
import 'package:bai_ktgk/home_menu.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeMenu(), // Chạy màn hình mới
      debugShowCheckedModeBanner: false,
    );
  }
}