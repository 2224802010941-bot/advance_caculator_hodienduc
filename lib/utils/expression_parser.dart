import 'package:math_expressions/math_expressions.dart';
import '../models/calculator_mode.dart';
import 'calculator_logic.dart';
class ExpressionParser {

  static String chuanHoaBieuThuc(String input) {
    String output = input;


    output = output.replaceAll('×', '*');
    output = output.replaceAll('÷', '/');
    output = output.replaceAll('π', '3.14159265');
    output = output.replaceAll('e', '2.71828182');


    output = output.replaceAllMapped(RegExp(r'(\d)([a-zA-Z\(πe])'), (Match m) {
      return '${m[1]}*${m[2]}';
    });

    return output;
  }


  static double tinhToanGiaTri(String bieuThuc) {
    try {
      Parser p = Parser();
      Expression exp = p.parse(bieuThuc);
      ContextModel cm = ContextModel();
      return exp.evaluate(EvaluationType.REAL, cm);
    } catch (e) {
      throw Exception("Lỗi biểu thức");
    }
  }
  final AngleMode angleMode;


  ExpressionParser({this.angleMode = AngleMode.degrees});


  String evaluate(String expression) {
    if (expression.isEmpty) return 'Error';
    if (RegExp(r'[\+\-\×\÷]{2,}').hasMatch(expression.replaceAll(' ', ''))) {
      return 'Error';
    }
    try {

      String finalExpression = expression
          .replaceAll('×', '*')
          .replaceAll('÷', '/')
          .replaceAll('mod', '%');

      //
      if (_isDivisionByZero(finalExpression)) {
        return 'Error';
      }


      Parser p = Parser();
      Expression exp = p.parse(finalExpression);
      ContextModel cm = ContextModel();


      double eval = exp.evaluate(EvaluationType.REAL, cm);


      return CalculatorLogic.formatResult(eval, 8);
    } catch (e) {
      return 'Error';
    }

  }
  bool _isDivisionByZero(String exp) {
    return exp.contains('/0') || exp.contains('%0');
  }
}