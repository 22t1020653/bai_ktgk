import 'package:bai_ktgk/bai1/my_place.dart';
import 'package:bai_ktgk/bai2/my_class.dart';
import 'package:bai_ktgk/bai3/du_lich.dart';
import 'package:bai_ktgk/bai4/my_hotel.dart';
import 'package:bai_ktgk/bai5/change_color_app.dart';
import 'package:bai_ktgk/bai5/countdown_timer.dart';
import 'package:bai_ktgk/bai5/counter_app.dart';
import 'package:bai_ktgk/bai6/form_login.dart';
import 'package:bai_ktgk/bai6/form_register.dart';
import 'package:bai_ktgk/bai7/my_product.dart';
import 'package:bai_ktgk/bai8/news_main.dart';
import 'package:bai_ktgk/bai9/login_profile.dart';
import 'package:flutter/material.dart';

class MenuItem {
  final int id;
  final String title;
  final Widget page;
  MenuItem(this.id, this.title, this.page);
}

final List<MenuItem> menuItems = [
  MenuItem(1, 'Bài 1 - Địa điểm', const MyPlace()),
  MenuItem(2, 'Bài 2 - Danh sách nhóm', const MyClass()),
  MenuItem(4, 'Bài 3 - Địa danh', const DuLich()),
  MenuItem(3, 'Bài 4 - Danh sách khách sạn', const MyHotel()),
  MenuItem(5, 'Bài 5 - Đổi màu nền', const ChangeColorApp()),
  MenuItem(6, 'Bài 6 - Đếm số', const CounterApp()),
  MenuItem(7, 'Bài 7 - Đếm giờ', const CountdownTimer()),
  MenuItem(8, 'Bài 8 - Form Đăng ký', const FormDangKy()),
  MenuItem(9, 'Bài 9 - Form Đăng nhập', const FormDangNhap()),
  MenuItem(10, 'Bài 10 - Danh sách sản phẩm (API)', const MyProduct()),
  MenuItem(11, 'Bài 11 - Tin tức (API)', const NewsApp()),
  MenuItem(12, 'Bài 12 - Login (API) and Profile', const LoginProfile()),
];

class HomeMenu extends StatefulWidget {
  const HomeMenu({super.key});

  @override
  State<HomeMenu> createState() => _HomeMenuState();
}

class _HomeMenuState extends State<HomeMenu> {
  MenuItem _selectedItem = menuItems.first;

  // --- Widget Sidebar (Danh sách bài tập cố định bên trái) ---
  Widget _buildSidebar() {
    return Container(
      width: 280, // Chiều rộng cố định của thanh bên
      color: Colors.white,
      child: Column(
        children: [
          // Header của Sidebar
          Container(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
            width: double.infinity,
            color: Colors.blueAccent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Nhóm 5 - Flutter',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
          // Danh sách cuộn
          Expanded(
            child: ListView.separated(
              itemCount: menuItems.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = menuItems[index];
                bool isSelected = _selectedItem.id == item.id;
                return ListTile(
                  title: Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? Colors.blueAccent : Colors.black87,
                    ),
                  ),
                  selected: isSelected,
                  selectedTileColor: Colors.blueAccent.withOpacity(0.1),
                  onTap: () => setState(() => _selectedItem = item),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Danh sách bài tập', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent,
        elevation: 2,
      ),
      body: Row(
        children: [
          // 1. Bên trái: Sidebar luôn hiển thị
          _buildSidebar(),
          
          // Đường kẻ dọc ngăn cách
          const VerticalDivider(width: 1, thickness: 1),
          
          // 2. Bên phải: Nội dung bài tập
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.grey[50],
                  width: double.infinity,
                  child: Text(
                    _selectedItem.title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueAccent),
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: KeyedSubtree(
                    key: ValueKey(_selectedItem.id),
                    child: _selectedItem.page,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}