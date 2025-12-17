
import 'dart:math';
import 'package:flutter/material.dart';

class ChangeColorApp extends StatefulWidget {
  const ChangeColorApp({super.key});
  @override
  State<ChangeColorApp> createState() => _ChangeColorAppState();
}

class _ChangeColorAppState extends State<ChangeColorApp> {
  Color currentColor = Colors.purple;
  final colors = [
    Colors.red,
    Colors.blue,
    Colors.yellow,
    Colors.pink,
    Colors.teal,
    Colors.green,
    Colors.brown,
    Colors.cyan,
    Colors.orange
  ];

  String getColorName(Color c) => {
        Colors.purple: "Tím",
        Colors.red: "Đỏ",
        Colors.blue: "Xanh dương",
        Colors.yellow: "Vàng",
        Colors.pink: "Hồng",
        Colors.teal: "Xanh ngọc",
        Colors.green: "Xanh lá",
        Colors.brown: "Nâu",
        Colors.cyan : "Xanh lơ",
         Colors.orange: "Cam"
      }[c] ?? "Không xác định";

  void changeColor() {
    final random = Random();
    setState(() {
      Color newColor;
      do {
        newColor = colors[random.nextInt(colors.length)];
      } while (newColor == currentColor);
      currentColor = newColor;
    });
  }

  void resetColor() => setState(() => currentColor = Colors.purple);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: currentColor,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white, // ✅ Giúp nút Back & icon đều trắng
        centerTitle: true,
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.palette_rounded, color: Colors.white),
            SizedBox(width: 8),
            Text("Ứng dụng Đổi màu nền",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text("Màu hiện tại",
              style: TextStyle(fontSize: 24, color: Colors.white)),
          const SizedBox(height: 10),
          Text(getColorName(currentColor),
              style: const TextStyle(
                  fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 40),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            _buildBtn(Icons.color_lens, "Đổi màu", const Color(0xFF4FC3F7), changeColor),
            const SizedBox(width: 16),
            _buildBtn(Icons.refresh, "Đặt lại", const Color(0xFF9E9E9E), resetColor),
          ]),
        ]),
      ),
    );
  }

  Widget _buildBtn(IconData icon, String text, Color color, VoidCallback onTap) =>
      ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: Colors.white),
        label: Text(text),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          textStyle: const TextStyle(fontSize: 18),
        ),
      );
}
