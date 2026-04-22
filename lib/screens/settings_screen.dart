import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = Provider.of<CalculatorProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Cài đặt"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        children: [

          ListTile(
            title: const Text("Đơn vị góc", style: TextStyle(color: Colors.white)),
            subtitle: Text(p.isDegree ? "Degrees (Độ)" : "Radians", style: const TextStyle(color: Colors.white60)),
            trailing: Switch(
              value: p.isDegree,
              onChanged: (val) => p.capNhatCaiDat(val, p.doChinhXac),
              activeColor: Colors.orange,
            ),
          ),
          ListTile(
            title: const Text("Giao diện tối", style: TextStyle(color: Colors.white)),
            subtitle: const Text("Chuyển đổi giữa chế độ sáng và tối", style: TextStyle(color: Colors.white60)),
            trailing: Switch(
              value: p.isDarkMode,
              onChanged: (val) => p.thayDoiGiaoDien(val),
              activeColor: Colors.orange,
            ),
          ),


          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Độ chính xác thập phân", style: TextStyle(color: Colors.white)),
                Slider(
                  value: p.doChinhXac.toDouble(),
                  min: 2,
                  max: 10,
                  divisions: 8,
                  label: p.doChinhXac.toString(),
                  activeColor: Colors.orange,
                  onChanged: (val) => p.capNhatCaiDat(p.isDegree, val.toInt()),
                ),
              ],
            ),
          ),


          const AboutListTile(
            icon: Icon(Icons.info, color: Colors.white60),
            applicationName: "Advanced Calculator",
            applicationVersion: "1.0.0",
            aboutBoxChildren: [
              Text("Máy tính cầm tay "),
            ],
          ),
        ],
      ),
    );
  }
}