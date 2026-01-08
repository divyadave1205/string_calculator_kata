class StringCalculator {
  int _callCount = 0;

  void Function(String input, int result)? addOccurred;

  int add(String numbers) {
    _callCount++;
    if (numbers.isEmpty) {
      addOccurred?.call(numbers, 0);
      return 0;
    }

    RegExp delimiterPattern = RegExp('[,\n]');
    if (numbers.startsWith('//')) {
      final delimiterEndIndex = numbers.indexOf('\n');
      String delimiterPart = numbers.substring(2, delimiterEndIndex);
      if (delimiterPart.contains('][')) {
        final delimiters = RegExp(r'\[(.*?)\]')
            .allMatches(delimiterPart)
            .map((m) => RegExp.escape(m.group(1)!))
            .toList();
        delimiterPattern = RegExp(delimiters.join('|'));
      } else if (delimiterPart.startsWith('[') && delimiterPart.endsWith(']')) {
        delimiterPart = delimiterPart.substring(1, delimiterPart.length - 1);
        delimiterPattern = RegExp(RegExp.escape(delimiterPart));
      } else {
        delimiterPattern = RegExp(RegExp.escape(delimiterPart));
      }
      numbers = numbers.substring(delimiterEndIndex + 1);
    }

    final values = numbers
        .split(delimiterPattern)
        .map(int.parse)
        .where((v) => v <= 1000)
        .toList();

    final negatives = values.where((v) => v < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception('negatives not allowed: ${negatives.join(',')}');
    }

    final result = values.reduce((sum, value) => sum + value);
    addOccurred?.call(numbers, result);
    return result;
  }

  int getCalledCount() => _callCount;
}
