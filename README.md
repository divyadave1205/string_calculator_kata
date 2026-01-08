# String Calculator Kata (TDD – Dart)

This repository contains my implementation of Roy Osherove’s
**String Calculator Kata**, built using **Test-Driven Development (TDD)** in **Dart**.

## 🧪 TDD Approach

I followed a strict TDD workflow:
1. Write a failing test
2. Implement minimal code to pass
3. Refactor
4. Commit after every step

Each commit represents one incremental step in the kata.

## ✅ Features Implemented

- Empty string returns 0
- Supports single and multiple numbers
- Supports newline and custom delimiters
- Supports delimiters of any length
- Supports multiple delimiters
- Throws exception for negative numbers (lists all negatives)
- Ignores numbers greater than 1000
- Tracks number of `add()` calls
- Emits event after every `add()` call

## 🛠 Tech Stack

- Language: **Dart**
- Testing: **test package**
- Methodology: **Test-Driven Development**

## ▶️ Running Tests

```bash
dart test

or Flutter
flutter test
