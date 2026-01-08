import 'package:test/test.dart';
import 'package:string_calculator_kata/string_calculator.dart';

void main() {
  test('Empty string returns 0', () {
    final calculator = StringCalculator();
    expect(calculator.add(''), 0);
  });
}
