import 'package:flutter/material.dart';
import 'room_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> rooms = [
      {"name": "Phòng ngủ", "icon": Icons.bed},
      {"name": "Phòng khách", "icon": Icons.chair},
      {"name": "Phòng bếp", "icon": Icons.kitchen},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Quản lý thiết bị điện",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        backgroundColor: const Color(0xFFFFC122),
        elevation: 0,
        centerTitle: true,
         actions: [
    IconButton(
      icon: const Icon(Icons.logout),
      tooltip: 'Đăng xuất',
      onPressed: () {
        // Xóa toàn bộ stack và quay về màn hình đăng nhập
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/login',
          (route) => false,
        );
      },
    ),
  ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFD54F), Color(0xFFFFF8E1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
          itemCount: rooms.length,
          separatorBuilder: (_, __) => const SizedBox(height: 24),
          itemBuilder: (context, index) {
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              elevation: 10,
              shadowColor: Colors.orange.withOpacity(0.35),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 24,
                ),
                leading: CircleAvatar(
                  radius: 38,
                  backgroundColor: const Color(0xFFFFC122).withOpacity(0.15),
                  child: Icon(
                    rooms[index]["icon"],
                    color: Colors.orange,
                    size: 42,
                  ),
                ),
                title: Text(
                  rooms[index]["name"],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 22,
                  color: Colors.grey,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          RoomDetailPage(roomName: rooms[index]["name"]),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
