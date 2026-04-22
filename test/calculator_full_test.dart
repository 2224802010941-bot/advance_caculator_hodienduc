import 'package:flutter_test/flutter_test.dart';
import 'package:advanced_calculator/utils/calculator_logic.dart';
import 'package:advanced_calculator/utils/expression_parser.dart';
import 'package:advanced_calculator/models/calculator_mode.dart';
import 'package:advanced_calculator/main.dart';

import 'dart:math' as math;

void main() {
  group('--- KIỂM THỬ LOGIC TOÁN HỌC (CalculatorLogic) ---', () {

    group('1. Hàm Giai thừa (Factorial):', () {
      test('Giai thừa của 0 và 1 phải bằng 1', () {
        expect(CalculatorLogic.factorial(0), 1);
        expect(CalculatorLogic.factorial(1), 1);
      });

      test('Giai thừa của 5 phải bằng 120', () {
        expect(CalculatorLogic.factorial(5), 120);
      });

      test('Lỗi khi tính giai thừa số âm', () {
        expect(() => CalculatorLogic.factorial(-1), throwsArgumentError);
      });
    });

    group('2. Hàm Lượng giác (Trigonometric):', () {
      test('Kiểm tra Sin/Cos/Tan ở chế độ Degree', () {
        expect(CalculatorLogic.sin(90, AngleUnit.degrees), closeTo(1, 1e-10));
        expect(CalculatorLogic.cos(0, AngleUnit.degrees), closeTo(1, 1e-10));
        expect(CalculatorLogic.tan(45, AngleUnit.degrees), closeTo(1, 1e-10));
      });

      test('Kiểm tra Sin ở chế độ Radian (π/2)', () {
        expect(CalculatorLogic.sin(math.pi / 2, AngleUnit.radians), closeTo(1, 1e-10));
      });
    });

    group('3. Hàm Logarit & Lũy thừa:', () {
      test('Logarit cơ số 10 và Logarit tự nhiên (ln)', () {
        expect(CalculatorLogic.log10(100), 2);
        expect(CalculatorLogic.ln(math.e), 1);
      });

      test('Căn bậc hai và Căn bậc ba', () {
        expect(CalculatorLogic.squareRoot(16), 4);
        expect(CalculatorLogic.cubeRoot(-8), -2);
      });

      test('Lũy thừa 2^10', () {
        expect(CalculatorLogic.power(2, 10), 1024);
      });
    });

    group('4. Chế độ Lập trình viên (Bitwise & Base):', () {
      test('Chuyển đổi sang hệ HEX/BIN/OCT', () {
        expect(CalculatorLogic.toBase(255, 16), '0xFF');
        expect(CalculatorLogic.toBase(10, 2), '0b1010');
      });

      test('Phép toán logic Bitwise', () {
        expect(CalculatorLogic.bitwiseAnd(12, 8), 8);
        expect(CalculatorLogic.bitwiseOr(12, 8), 12);
        expect(CalculatorLogic.bitwiseXor(12, 8), 4);
      });
    });
  });

  group('--- KIỂM THỬ XỬ LÝ BIỂU THỨC (ExpressionParser) ---', () {
    final parser = ExpressionParser(angleMode: AngleMode.degrees);

    group('1. Phép tính cơ bản & Thứ tự ưu tiên:', () {
      test('Phép tính cộng trừ nhân chia đơn giản', () {
        expect(parser.evaluate('10+5×2'), '20');
        expect(parser.evaluate('(10+5)×2'), '30');
      });

      test('Phép chia lấy dư (mod)', () {
        expect(parser.evaluate('10%3'), '1');
      });
    });

    group('2. Biểu thức phức tạp:', () {
      test('Kết hợp căn bậc hai và lũy thừa', () {
        expect(parser.evaluate('sqrt(9)+2^3'), '11');
      });

      test('Biểu thức có số thập phân', () {
        expect(parser.evaluate('1.5×2+0.5'), '3.5');
      });
    });

    group('3. Xử lý lỗi (Error Handling):', () {
      test('Lỗi chia cho 0', () {
        expect(parser.evaluate('8÷0'), 'Error');
      });

      test('Lỗi căn bậc hai số âm', () {
        expect(parser.evaluate('sqrt(-4)'), 'Error');
      });

      test('Biểu thức sai cú pháp', () {
        expect(parser.evaluate('5++5'), 'Error');
        expect(parser.evaluate(''), 'Error');
      });
    });
  });

  group('--- KIỂM THỬ ĐỊNH DẠNG KẾT QUẢ (Formatting) ---', () {
    test('Xóa số 0 thừa sau dấu phẩy', () {
      expect(CalculatorLogic.formatResult(5.000, 2), '5');
      expect(CalculatorLogic.formatResult(5.1200, 4), '5.12');
    });

    test('Làm tròn theo độ chính xác', () {
      expect(CalculatorLogic.formatResult(math.pi, 2), '3.14');
    });
  });
}