import 'package:flutter/material.dart';
import '../utils/constants.dart';

class CalculatorButton extends StatefulWidget {
  final String text;
  final Color color;
  final Color textColor;
  final VoidCallback onPressed;

  const CalculatorButton({
    super.key,
    required this.text,
    required this.color,
    required this.textColor,
    required this.onPressed,
  });

  @override
  State<CalculatorButton> createState() => _CalculatorButtonState();
}

class _CalculatorButtonState extends State<CalculatorButton> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {

    bool isDark = Theme.of(context).brightness == Brightness.dark;

    Color finalBgColor = widget.color;
    Color finalTextColor = widget.textColor;


    if (!isDark) {
      if (widget.color == const Color(0xFF1E1E1E) || widget.color == Colors.black87) {
        finalBgColor = Colors.grey[200]!;
        finalTextColor = Colors.black87;
      }

      else if (widget.color == Colors.orange) {
        finalBgColor = Colors.orangeAccent;
        finalTextColor = Colors.white;
      }
    }

    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = 0.9),
      onTapUp: (_) {
        setState(() => _scale = 1.0);
        widget.onPressed();
      },
      onTapCancel: () => setState(() => _scale = 1.0),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 100),
        child: Container(
          decoration: BoxDecoration(
            color: finalBgColor,
            borderRadius: BorderRadius.circular(AppStyles.radiusNut),

            boxShadow: !isDark ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              )
            ] : null,
          ),
          child: Center(
            child: Text(
              widget.text,
              style: TextStyle(
                color: finalTextColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                fontFamily: 'Roboto',
              ),
            ),
          ),
        ),
      ),
    );
  }
}