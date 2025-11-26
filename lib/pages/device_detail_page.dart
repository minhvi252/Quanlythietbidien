import 'package:flutter/material.dart';
import 'dart:math' as math;

class DeviceDetailPage extends StatefulWidget {
  final String deviceName;
  final bool initialStatus;

  const DeviceDetailPage({
    super.key,
    required this.deviceName,
    required this.initialStatus,
  });

  @override
  State<DeviceDetailPage> createState() => _DeviceDetailPageState();
}

class _DeviceDetailPageState extends State<DeviceDetailPage>
    with TickerProviderStateMixin {
  late bool isOn;
  double brightness = 50;
  double temperature = 24;
  double volume = 30;
  double fanSpeed = 2;
  double fridgeTemp = 5;
  double freezerTemp = -16;
  double power = 50;
  String acMode = "Auto";
  String projectorMode = "Cinema";
  String airMode = "Auto";
  String tvSource = "HDMI1";
  String hoodLevel = "Medium";
  String timer = "10 phút";

  late AnimationController _fanController;
  late AnimationController _fridgeEffectController;

  @override
  void initState() {
    super.initState();
    isOn = widget.initialStatus;

    _fanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fridgeEffectController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _fanController.dispose();
    _fridgeEffectController.dispose();
    super.dispose();
  }

  IconData _getDeviceIcon() {
    switch (widget.deviceName) {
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

  Color _getBaseColor() {
    switch (widget.deviceName) {
      case "Đèn ngủ":
      case "Đèn trần":
        return Colors.orange;
      case "Máy lạnh":
        return Colors.blue;
      case "Máy chiếu phim":
        return Colors.deepPurple;
      case "Tivi":
        return Colors.green;
      case "Máy lọc không khí":
        return Colors.lightBlue;
      case "Máy hút mùi":
        return Colors.brown;
      case "Tủ lạnh":
        return Colors.teal;
      case "Bếp điện":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildDeviceIcon() {
    final color = isOn
        ? (widget.deviceName.contains("Đèn")
              ? _getBaseColor().withOpacity(brightness / 100)
              : _getBaseColor())
        : Colors.black38;

    Widget icon = Icon(_getDeviceIcon(), size: 100, color: color);

    // Hiệu ứng quay cho máy lọc không khí
    if (widget.deviceName == "Máy lọc không khí") {
      _fanController.duration = Duration(
        milliseconds: (2000 ~/ fanSpeed.clamp(1, 5)),
      );
      if (isOn) {
        _fanController.repeat();
      } else {
        _fanController.stop();
      }
      icon = RotationTransition(turns: _fanController, child: icon);
    }

    // Hiệu ứng sáng cho đèn
    if (widget.deviceName.contains("Đèn")) {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: isOn
              ? [
                  BoxShadow(
                    color: Colors.orange.withOpacity(brightness / 100),
                    blurRadius: 40,
                    spreadRadius: 10,
                  ),
                ]
              : [],
        ),
        child: icon,
      );
    }

    // Hiệu ứng đỏ tỏa cho bếp điện
    if (widget.deviceName == "Bếp điện") {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: isOn
              ? [
                  BoxShadow(
                    color: Colors.red.withOpacity(power / 100),
                    blurRadius: 40,
                    spreadRadius: 15,
                  ),
                ]
              : [],
        ),
        child: icon,
      );
    }

    // Hiệu ứng "lạnh" nhấp nháy cho tủ lạnh
    if (widget.deviceName == "Tủ lạnh") {
      return AnimatedBuilder(
        animation: _fridgeEffectController,
        builder: (context, child) {
          final glow =
              (math.sin(_fridgeEffectController.value * 2 * math.pi) + 1) / 2;
          return Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: isOn
                  ? [
                      BoxShadow(
                        color: Colors.blueAccent.withOpacity(glow * 0.6),
                        blurRadius: 30,
                        spreadRadius: 10,
                      ),
                    ]
                  : [],
            ),
            child: icon,
          );
        },
      );
    }

    return icon;
  }

  Widget _buildConfigTile({
    required String title,
    required Widget trailing,
    String? subtitle,
  }) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: trailing,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
    );
  }

  void _showSnack(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        backgroundColor: _getBaseColor().withOpacity(0.9),
      ),
    );
  }

  List<Widget> _buildDeviceConfigs() {
    final List<Widget> configs = [];

    // 🌕 ĐÈN
    if (widget.deviceName.contains("Đèn")) {
      configs.add(
        _buildConfigTile(
          title: "Độ sáng",
          subtitle: "${brightness.toInt()}%",
          trailing: SizedBox(
            width: 180,
            child: Slider(
              value: brightness,
              min: 0,
              max: 100,
              activeColor: Colors.orange,
              onChanged: (val) => setState(() => brightness = val),
            ),
          ),
        ),
      );
    }

    // ❄️ MÁY LẠNH
    if (widget.deviceName == "Máy lạnh") {
      configs.addAll([
        _buildConfigTile(
          title: "Nhiệt độ",
          subtitle: "${temperature.toInt()}°C",
          trailing: SizedBox(
            width: 180,
            child: Slider(
              value: temperature,
              min: 16,
              max: 30,
              activeColor: Colors.blue,
              onChanged: (val) => setState(() => temperature = val),
            ),
          ),
        ),
        _buildConfigTile(
          title: "Chế độ",
          trailing: DropdownButton<String>(
            value: acMode,
            items: [
              "Auto",
              "Làm lạnh",
              "Sưởi",
              "Quạt",
            ].map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
            onChanged: (val) {
              setState(() => acMode = val!);
              _showSnack("Đã chọn chế độ: $acMode");
            },
          ),
        ),
      ]);
    }

    // 💨 MÁY LỌC KHÔNG KHÍ
    if (widget.deviceName == "Máy lọc không khí") {
      configs.addAll([
        _buildConfigTile(
          title: "Chế độ lọc",
          trailing: DropdownButton<String>(
            value: airMode,
            items: [
              "Auto",
              "Sleep",
              "Turbo",
            ].map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
            onChanged: (val) {
              setState(() => airMode = val!);
              _showSnack("Chế độ lọc: $airMode");
            },
          ),
        ),
        _buildConfigTile(
          title: "Tốc độ quạt",
          subtitle: fanSpeed.toStringAsFixed(1),
          trailing: SizedBox(
            width: 180,
            child: Slider(
              value: fanSpeed,
              min: 1,
              max: 5,
              divisions: 4,
              activeColor: Colors.lightBlue,
              onChanged: (val) => setState(() => fanSpeed = val),
            ),
          ),
        ),
      ]);
    }

    // 🍳 BẾP ĐIỆN
    if (widget.deviceName == "Bếp điện") {
      configs.addAll([
        _buildConfigTile(
          title: "Công suất",
          subtitle: "${power.toInt()}%",
          trailing: SizedBox(
            width: 180,
            child: Slider(
              value: power,
              min: 0,
              max: 100,
              activeColor: Colors.redAccent,
              onChanged: (val) => setState(() => power = val),
            ),
          ),
        ),
        _buildConfigTile(
          title: "Hẹn giờ tắt",
          trailing: DropdownButton<String>(
            value: timer,
            items: [
              "10 phút",
              "20 phút",
              "30 phút",
              "60 phút",
            ].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
            onChanged: (val) {
              setState(() => timer = val!);
              _showSnack("Đã đặt hẹn giờ: $timer");
            },
          ),
        ),
      ]);
    }

    // 🧊 TỦ LẠNH
    if (widget.deviceName == "Tủ lạnh") {
      configs.addAll([
        _buildConfigTile(
          title: "Nhiệt độ ngăn mát",
          subtitle: "${fridgeTemp.toInt()}°C",
          trailing: SizedBox(
            width: 180,
            child: Slider(
              value: fridgeTemp,
              min: 2,
              max: 8,
              divisions: 6,
              activeColor: Colors.teal,
              onChanged: (val) => setState(() => fridgeTemp = val),
            ),
          ),
        ),
        _buildConfigTile(
          title: "Nhiệt độ ngăn đá",
          subtitle: "${freezerTemp.toInt()}°C",
          trailing: SizedBox(
            width: 180,
            child: Slider(
              value: freezerTemp,
              min: -24,
              max: -10,
              divisions: 14,
              activeColor: Colors.blueAccent,
              onChanged: (val) => setState(() => freezerTemp = val),
            ),
          ),
        ),
      ]);
    }

    // 🧺 MÁY HÚT MÙI
    if (widget.deviceName == "Máy hút mùi") {
      configs.addAll([
        _buildConfigTile(
          title: "Mức công suất",
          trailing: DropdownButton<String>(
            value: hoodLevel,
            items: [
              "Low",
              "Medium",
              "High",
            ].map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
            onChanged: (val) {
              setState(() => hoodLevel = val!);
              _showSnack("Đã chọn mức: $hoodLevel");
            },
          ),
        ),
        _buildConfigTile(
          title: "Hẹn giờ tắt",
          trailing: DropdownButton<String>(
            value: timer,
            items: [
              "10 phút",
              "20 phút",
              "30 phút",
            ].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
            onChanged: (val) {
              setState(() => timer = val!);
              _showSnack("Hẹn giờ: $timer");
            },
          ),
        ),
      ]);
    }

    // 🎬 MÁY CHIẾU PHIM
    if (widget.deviceName == "Máy chiếu phim") {
      configs.add(
        _buildConfigTile(
          title: "Chế độ hiển thị",
          trailing: DropdownButton<String>(
            value: projectorMode,
            items: [
              "Cinema",
              "Game",
              "Presentation",
              "Dynamic",
            ].map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
            onChanged: (val) {
              setState(() => projectorMode = val!);
              _showSnack("Đã chuyển sang: $projectorMode");
            },
          ),
        ),
      );
    }

    // 📺 TIVI
    if (widget.deviceName == "Tivi") {
      configs.add(
        _buildConfigTile(
          title: "Nguồn phát",
          trailing: DropdownButton<String>(
            value: tvSource,
            items: [
              "HDMI1",
              "HDMI2",
              "USB",
            ].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
            onChanged: (val) {
              setState(() => tvSource = val!);
              _showSnack("Nguồn phát: $tvSource");
            },
          ),
        ),
      );
    }

    return configs;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, isOn);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.deviceName,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xFFFFC122),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFFD54F), Color(0xFFFFF8E1)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: ListView(
            children: [
              const SizedBox(height: 20),
              Center(child: _buildDeviceIcon()),
              const SizedBox(height: 20),
              _buildConfigTile(
                title: "Công tắc",
                trailing: Switch(
                  value: isOn,
                  activeColor: Colors.orange,
                  onChanged: (val) => setState(() => isOn = val),
                ),
              ),
              const Divider(thickness: 1),
              ..._buildDeviceConfigs(),
            ],
          ),
        ),
      ),
    );
  }
}
