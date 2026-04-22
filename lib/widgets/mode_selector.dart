import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import '../models/calculator_mode.dart';

class ModeSelector extends StatelessWidget {
  const ModeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final p = Provider.of<CalculatorProvider>(context);

    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          _buildTab(context, "Cơ bản", CalculatorMode.basic, p),
          _buildTab(context, "Khoa học", CalculatorMode.scientific, p),
          _buildTab(context, "Lập trình", CalculatorMode.programmer, p),
        ],
      ),
    );
  }

  Widget _buildTab(BuildContext context, String title, CalculatorMode mode, CalculatorProvider p) {
    bool isSelected = p.cheDoHienTai == mode;
    return Expanded(
      child: GestureDetector(
        onTap: () => p.doiCheDo(mode),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? Colors.orange : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            title,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}