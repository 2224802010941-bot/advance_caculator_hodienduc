import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = Provider.of<CalculatorProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Lịch sử tính toán"),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () => p.xoaLichSu(),
          )
        ],
      ),

      body: p.danhSachLichSu.isEmpty
          ? const Center(
        child: Text(
            "Chưa có lịch sử",
            style: TextStyle(color: Colors.white60)
        ),
      )
          : ListView.separated(
        itemCount: p.danhSachLichSu.length,

        separatorBuilder: (context, index) => const Divider(
          color: Colors.white10,
          height: 1,
          indent: 16,
          endIndent: 16,
        ),
        itemBuilder: (context, index) {

          final item = p.danhSachLichSu.reversed.toList()[index];

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            title: Text(
                item,
                style: const TextStyle(color: Colors.white, fontSize: 18)
            ),
            leading: const Icon(Icons.history, color: Colors.orangeAccent, size: 20),
            onTap: () {
            },
          );
        },
      ),
    );
  }
}