import 'dart:math' as math; // Phải có 'as math' để dùng tiền tố math.
import '../models/calculator_mode.dart';
class CalculatorLogic {

  static Map<String, String> chuyenDoiHeSo(String soThapPhan) {
    try {
      int giaTri = int.parse(soThapPhan);

      return {
        'DEC': giaTri.toString(),
        'BIN': giaTri.toRadixString(2).toUpperCase(),
        'OCT': giaTri.toRadixString(8).toUpperCase(),
        'HEX': giaTri.toRadixString(16).toUpperCase(),
      };
    } catch (e) {

      return {'DEC': '0', 'BIN': '0', 'OCT': '0', 'HEX': '0'};
    }
  }
  static int factorial(int n) {
    if (n < 0) throw ArgumentError("Không thể tính giai thừa số âm");
    if (n == 0 || n == 1) return 1;
    return n * factorial(n - 1);
  }


  static double sin(double value, AngleUnit mode) {
    double rad = (mode == AngleUnit.degrees) ? value * (math.pi / 180) : value;
    return math.sin(rad);
  }

  static double cos(double value, AngleUnit mode) {
    double rad = (mode == AngleUnit.degrees) ? value * (math.pi / 180) : value;
    return math.cos(rad);
  }

  static double tan(double value, AngleUnit mode) {
    double rad = (mode == AngleUnit.degrees) ? value * (math.pi / 180) : value;
    return math.tan(rad);
  }


  static double log10(double n) => math.log(n) / math.ln10;
  static double ln(double n) {
    if (n <= 0) throw ArgumentError();
    return math.log(n);
  }

  static double squareRoot(double n) {
    if (n < 0) throw ArgumentError();
    return math.sqrt(n);
  }

  static double cubeRoot(double n) {
    if (n >= 0) {
      return math.pow(n, 1 / 3).toDouble();
    } else {

      return -math.pow(-n, 1 / 3).toDouble();
    }
  }
  static double power(double a, double b) => math.pow(a, b).toDouble();


  static String toBase(int value, int radix) {
    String res = value.toRadixString(radix).toUpperCase();
    if (radix == 16) return '0x$res';
    if (radix == 2) return '0b$res';
    if (radix == 8) return '0o$res';
    return res;
  }

  static int bitwiseAnd(int a, int b) => a & b;
  static int bitwiseOr(int a, int b) => a | b;
  static int bitwiseXor(int a, int b) => a ^ b;


  static String formatResult(double result, int precision) {
    if (result.isNaN) return "Error";
    if (result.isInfinite) return "∞";

    String formatted = result.toStringAsFixed(precision);
    if (formatted.contains('.')) {
      formatted = formatted.replaceAll(RegExp(r'0*$'), '').replaceAll(
          RegExp(r'\.$'), '');
    }
    return formatted;
  }
}