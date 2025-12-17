import 'package:flutter/material.dart';
import 'dart:async'; // Cần thiết cho Timer

class CountdownTimer extends StatefulWidget {
  const CountdownTimer({super.key});

  @override
  State<CountdownTimer> createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  static const int _START_SECONDS = 180; 

  Timer? _timer;
  int _currentSeconds = _START_SECONDS; // Bắt đầu đếm từ 180 giây
  bool _isRunning = false;

  // --- HÀM HỖ TRỢ: Định dạng thời gian MM:SS ---
  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remainingSeconds';
  }
  
  // --- HÀM LOGIC ---

  void _startTimer() {
    // Nếu đang chạy hoặc đã hết giờ, không làm gì cả
    if (_isRunning || _currentSeconds <= 0) {
      if (_currentSeconds <= 0) {
        // Đặt lại về giá trị ban đầu nếu người dùng cố gắng Bắt đầu khi đã về 0
        _resetTimer(); 
        _startTimer(); // Bắt đầu lại sau khi Reset
      }
      return;
    }

    _timer?.cancel();
    setState(() {
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentSeconds <= 0) {
        timer.cancel();
        setState(() {
          _isRunning = false;
        });
        _showTimeUpAlert();
      } else {
        setState(() {
          _currentSeconds--;
        });
      }
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      // Đặt lại về 180 giây
      _currentSeconds = _START_SECONDS; 
      _isRunning = false;
      // Không cần _inputController.clear() nữa
    });
  }

  void _showTimeUpAlert() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('🎉 Hết thời gian!', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.red.shade700,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    // Không cần _inputController.dispose() nữa
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Tự động chuyển đổi giữa nút Bắt đầu và Tạm dừng
    final buttonLabel = _isRunning ? 'Tạm dừng' : 'Bắt đầu';
    final buttonIcon = _isRunning ? Icons.pause : Icons.play_arrow;
    final buttonColor = _isRunning ? Colors.orange : Colors.green;
    
    // Logic cho màu chữ: Đỏ khi < 10 giây
    final displayColor = _currentSeconds <= 10 && _currentSeconds > 0 ? Colors.red : Colors.green.shade700;


    return Scaffold(
      appBar: AppBar(
        title: const Text('Ứng dụng Đếm Giờ'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Tiêu đề
              const Text(
                'Thời gian còn lại:', 
                style: TextStyle(fontSize: 20, color: Colors.grey)
              ),
              const SizedBox(height: 10),

              // Hiển thị thời gian MM:SS
              Text(
                _formatTime(_currentSeconds),
                style: TextStyle(
                  fontSize: 100,
                  fontWeight: FontWeight.bold,
                  color: displayColor,
                ),
              ),
              const SizedBox(height: 60),

              // Các nút điều khiển
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  // Nút Bắt đầu / Tạm dừng
                  ElevatedButton.icon(
                    onPressed: _isRunning ? _timer?.cancel : _startTimer, // Tạm dừng nếu đang chạy
                    icon: Icon(buttonIcon),
                    label: Text(buttonLabel),
                    style: ElevatedButton.styleFrom(backgroundColor: buttonColor, foregroundColor: Colors.white),
                  ),
                  const SizedBox(width: 20),

                  // Nút Đặt lại
                  OutlinedButton.icon(
                    onPressed: _resetTimer,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Đặt lại'),
                    style: OutlinedButton.styleFrom(foregroundColor: Colors.black),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}