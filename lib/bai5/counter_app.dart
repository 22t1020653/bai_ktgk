import 'package:flutter/material.dart';

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: CounterHome(),
    );
  }
}

class CounterHome extends StatefulWidget {
  const CounterHome({super.key});

  @override
  State<CounterHome> createState() => _CounterHomeState();
}

class _CounterHomeState extends State<CounterHome> {
  int _counter = 0;

  Color _getColor() {
    if (_counter > 0) return Colors.green;
    if (_counter < 0) return Colors.red;
    return Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAFF),
      appBar: AppBar(
        title: const Text("Ứng dụng Đếm Số"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        foregroundColor: Colors.white,
      ),


      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Giá trị hiện tại:",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500)),

              const SizedBox(height: 16),

              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                    fontSize: 80,
                    fontWeight: FontWeight.bold,
                    color: _getColor()),
                child: Text('$_counter'),
              ),

              const SizedBox(height: 40),


              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildButton("Giảm", Colors.redAccent, Icons.remove_circle,
                      () => setState(() => _counter--)),
                  const SizedBox(width: 16),
                  _buildButton("Reset", Colors.grey, Icons.refresh,
                      () => setState(() => _counter = 0)),
                  const SizedBox(width: 16),
                  _buildButton("Tăng", Colors.green, Icons.add_circle,
                      () => setState(() => _counter++)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildButton(
      String label, Color color, IconData icon, VoidCallback onTap) {
    return ElevatedButton.icon(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
      ),
      icon: Icon(icon, color: Colors.white, size: 22),
      label: Text(label,
          style: const TextStyle(fontSize: 18, color: Colors.white)),
    );
  }
}