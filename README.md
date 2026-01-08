# String Calculator Kata (TDD – Dart)

This project is a Dart implementation of the **String Calculator Kata**, developed using **strict Test Driven Development (TDD)** principles.

Each feature was built incrementally by first writing a failing test, then implementing the minimum code required to pass the test, followed by refactoring.

---

## Problem Statement

The goal of this kata is to create a `StringCalculator` class with an `add()` method that can:

- Parse numbers from a string
- Support multiple and custom delimiters
- Handle edge cases like negative numbers and large values
- Be developed step-by-step using Test Driven Development

---

## TDD Approach

This project strictly follows the **Red → Green → Refactor** cycle:

1. Write a failing unit test for a new requirement
2. Run tests and observe the failure (Red)
3. Write the minimum code to make the test pass (Green)
4. Refactor the code while keeping all tests passing
5. Commit the change

Each commit in the repository represents **one small TDD step**, showing how the solution evolved incrementally.

---

## Features Implemented

- ✅ Empty string returns `0`
- ✅ Single and multiple numbers supported
- ✅ Supports comma and newline as delimiters
- ✅ Custom delimiter support (`//;\n1;2`)
- ✅ Delimiters of any length (`//[***]\n1***2***3`)
- ✅ Multiple delimiters (`//[*][%]\n1*2%3`)
- ✅ Multiple delimiters with variable length (`//[**][%%]\n1**2%%3`)
- ✅ Throws exception for negative numbers
- ✅ Exception message includes **all** negative numbers
- ✅ Numbers greater than `1000` are ignored
- ✅ Tracks how many times `add()` is called
- ✅ Emits an event after every `add()` call

---

## Example Usage

```dart
final calculator = StringCalculator();

calculator.add("1,2,3"); // 6
calculator.add("//[**][%%]\n1**2%%3"); // 6

print(calculator.getCalledCount()); // 2 
```

## ▶️ Running Tests

```bash
dart test
```

## Project Structure

lib/
  string_calculator.dart
test/
  string_calculator_test.dart