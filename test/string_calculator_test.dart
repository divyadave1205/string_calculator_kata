import 'package:test/test.dart';
import 'package:string_calculator_kata/string_calculator.dart';

void main() {
  test('Empty string returns 0', () {
    final calculator = StringCalculator();
    expect(calculator.add(''), 0);
  });
  test('Single number returns value', () {
    final calculator = StringCalculator();
    expect(calculator.add('1'), 1);
  });
  test('Two numbers separated by comma return sum', () {
    final calculator = StringCalculator();
    expect(calculator.add('1,2'), 3);
  });
  test('Multiple numbers return sum', () {
    final calculator = StringCalculator();
    expect(calculator.add('1,2,3,4'), 10);
  });
  test('New line can be used as a delimiter', () {
    final calculator = StringCalculator();
    expect(calculator.add('1\n2,3'), 6);
  });
  test('Custom delimiter can be defined', () {
    final calculator = StringCalculator();
    expect(calculator.add('//;\n1;2'), 3);
  });
  test('Negative numbers throw exception', () {
    final calculator = StringCalculator();
    expect(() => calculator.add('1,-2'), throwsException);
  });
  test('Exception shows all negative numbers', () {
    final calculator = StringCalculator();

    expect(
      () => calculator.add('1,-2,-3'),
      throwsA(predicate((e) => e.toString().contains('-2,-3'))),
    );
  });
  test('Numbers greater than 1000 are ignored', () {
    final calculator = StringCalculator();
    expect(calculator.add('2,1001'), 2);
  });
  test('Delimiter of any length can be defined', () {
    final calculator = StringCalculator();
    expect(calculator.add('//[***]\n1***2***3'), 6);
  });
  test('Multiple delimiters are supported', () {
    final calculator = StringCalculator();
    expect(calculator.add('//[*][%]\n1*2%3'), 6);
  });
  test('Multiple delimiters with length longer than one char', () {
    final calculator = StringCalculator();
    expect(calculator.add('//[**][%%]\n1**2%%3'), 6);
  });
  test('GetCalledCount tracks number of Add() calls', () {
    final calculator = StringCalculator();
    expect(calculator.getCalledCount(), 0);

    calculator.add('1,2');
    calculator.add('3');

    expect(calculator.getCalledCount(), 2);
  });
  test('AddOccurred event is triggered after Add()', () {
    final calculator = StringCalculator();
    String? capturedInput;
    int? capturedResult;

    calculator.addOccurred = (input, result) {
      capturedInput = input;
      capturedResult = result;
    };

    calculator.add('1,2');

    expect(capturedInput, '1,2');
    expect(capturedResult, 3);
  });

}
