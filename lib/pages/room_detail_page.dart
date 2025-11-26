import 'dart:math';
import 'package:flutter/material.dart';
import 'device_detail_page.dart';

class RoomDetailPage extends StatefulWidget {
  final String roomName;

  const RoomDetailPage({super.key, required this.roomName});

  @override
  State<RoomDetailPage> createState() => _RoomDetailPageState();
}

class _RoomDetailPageState extends State<RoomDetailPage> {
  Map<String, bool> devices = {};
  late int temperature;
  late int humidity;

  @override
  void initState() {
    super.initState();
    temperature = 22 + Random().nextInt(9); // 22 - 30
    humidity = 40 + Random().nextInt(31); // 40 - 70

    // Cấu hình thiết bị theo từng phòng
    if (widget.roomName == "Phòng ngủ") {
      devices = {
        "Đèn ngủ": false,
        "Máy lạnh": false,
        "Máy chiếu phim": false,
        "Máy lọc không khí": false,
      };
    } else if (widget.roomName == "Phòng khách") {
      devices = {
        "Đèn trần": false,
        "Tivi": false,
        "Máy lạnh": false,
        "Máy lọc không khí": false,
      };
    } else {
      devices = {
        "Đèn trần": false,
        "Máy hút mùi": false,
        "Tủ lạnh": false,
        "Bếp điện": false,
      };
    }
  }

  IconData _getDeviceIcon(String deviceName) {
    switch (deviceName) {
      case "Đèn ngủ":
      case "Đèn trần":
        return Icons.lightbulb;
      case "Máy lạnh":
        return Icons.ac_unit;
      case "Máy chiếu phim":
        return Icons.movie;
      case "Tivi":
        return Icons.tv;
      case "Máy lọc không khí":
        return Icons.air;
      case "Máy hút mùi":
        return Icons.filter_alt;
      case "Tủ lạnh":
        return Icons.kitchen;
      case "Bếp điện":
        return Icons.electric_bolt;
      default:
        return Icons.devices;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.roomName,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFC122),
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFD54F), Color(0xFFFFF8E1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: devices.length,
                separatorBuilder: (_, __) => const SizedBox(height: 20),
                itemBuilder: (context, index) {
                  String deviceName = devices.keys.elementAt(index);
                  bool isOn = devices[deviceName]!;
                  IconData icon = _getDeviceIcon(deviceName);

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        if (isOn)
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.4),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                      ],
                    ),
                    child: Card(
                      color: isOn ? Colors.orange[50] : Colors.white,
                      elevation: 8,
                      shadowColor: Colors.orange.withOpacity(0.3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 20,
                        ),
                        leading: CircleAvatar(
                          radius: 35,
                          backgroundColor: isOn
                              ? Colors.orange.withOpacity(0.2)
                              : Colors.grey.withOpacity(0.2),
                          child: Icon(
                            icon,
                            size: 36,
                            color: isOn ? Colors.orange : Colors.black54,
                          ),
                        ),
                        title: Text(
                          deviceName,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: isOn ? Colors.orange[800] : Colors.black87,
                          ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          size: 20,
                          color: isOn ? Colors.orange : Colors.grey,
                        ),
                        onTap: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DeviceDetailPage(
                                deviceName: deviceName,
                                initialStatus: isOn,
                              ),
                            ),
                          );
                          if (result != null) {
                            setState(() {
                              devices[deviceName] = result;
                            });
                          }
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            // Thông tin nhiệt độ và độ ẩm
            Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 25,
                  horizontal: 40,
                ),
                child: Column(
                  children: [
                    Text(
                      "🌡 Nhiệt độ: $temperature°C",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "💧 Độ ẩm: $humidity%",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
