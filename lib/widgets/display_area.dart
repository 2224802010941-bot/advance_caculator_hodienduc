import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import '../models/calculator_mode.dart';

class DisplayArea extends StatelessWidget {
  const DisplayArea({super.key});

  @override
  Widget build(BuildContext context) {

    final p = Provider.of<CalculatorProvider>(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      alignment: Alignment.bottomRight,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [

          if (p.cheDoHienTai == CalculatorMode.programmer) ...[
            _baseRow("HEX", p.hex, p),
            _baseRow("DEC", p.dec, p),
            _baseRow("OCT", p.oct, p),
            _baseRow("BIN", p.bin, p),
            const Divider(color: Colors.white24, height: 16),
          ],


          Text(
            p.bieuThuc,
            style: const TextStyle(color: Colors.white70, fontSize: 24),
          ),
          const SizedBox(height: 8),


          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              p.ketQua,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 56,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _baseRow(String label, String value, CalculatorProvider p) {

    bool isSelected = (p.currentBase == label);

    return InkWell(
      onTap: () {

        p.changeBase(label);
      },
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
                label,
                style: TextStyle(

                    color: isSelected ? Colors.cyanAccent : Colors.white38,
                    fontSize: 12,
                    fontWeight: FontWeight.bold
                )
            ),
            Text(
                value.isEmpty ? "0" : value,
                style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white54,
                    fontSize: 14,
                    fontFamily: 'monospace'
                )
            ),
          ],
        ),
      ),
    );
  }
}