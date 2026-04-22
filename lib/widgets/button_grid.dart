import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import '../models/calculator_mode.dart';
import 'calculator_button.dart';

class ButtonGrid extends StatelessWidget {
  const ButtonGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final p = Provider.of<CalculatorProvider>(context);


    List<String> buttons = [];
    int crossAxisCount = 4; //

    if (p.cheDoHienTai == CalculatorMode.basic) {
      buttons = [
        'C', 'DEL', 'mod', '÷',
        '7', '8', '9', '×',
        '4', '5', '6', '-',
        '1', '2', '3', '+',
        '+/-', '0', '.', '='
      ];
    } else if (p.cheDoHienTai == CalculatorMode.scientific) {
      crossAxisCount = 5; //
      buttons = [
        'sin', 'cos', 'tan', 'log', 'ln',
        'sqrt', '^', '(', ')', '÷',
        '7', '8', '9', 'C', '×',
        '4', '5', '6', 'DEL', '-',
        '1', '2', '3', 'π', '+',
        '0', '.', 'e', 'Ans', '='
      ];
    } else {

      buttons = [
        'A', 'B', 'C', 'DEL',
        'D', 'E', 'F', 'AC',
        '7', '8', '9', '÷',
        '4', '5', '6', '×',
        '1', '2', '3', '-',
        '0', 'OR', 'AND', '+', '='
      ];
    }

    return GridView.builder(
      padding: const EdgeInsets.all(10),
      physics: const NeverScrollableScrollPhysics(),
      itemCount: buttons.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 3,
        crossAxisSpacing: 3,
        childAspectRatio: 1.7,
      ),
      itemBuilder: (context, index) {
        return CalculatorButton(
          text: buttons[index],
          onPressed: () => p.nhanNut(buttons[index]),

          color: _getMauNen(buttons[index]),
          textColor: _getMauChu(buttons[index]),
        );
      },
    );
  }

  Color _getMauNen(String label) {
    if (label == '=') return Colors.orange;
    if (['C', 'DEL', 'AC'].contains(label)) return Colors.redAccent.withOpacity(0.1);
    if (RegExp(r'[a-z]').hasMatch(label) || ['π', 'e', '^', 'sqrt'].contains(label)) {
      return Colors.blueGrey[900]!;
    }
    return const Color(0xFF1E1E1E);
  }

  Color _getMauChu(String label) {
    if (['÷', '×', '-', '+', '='].contains(label)) return Colors.orange;
    if (RegExp(r'[a-z]').hasMatch(label)) return Colors.cyanAccent;
    return Colors.white;
  }
}