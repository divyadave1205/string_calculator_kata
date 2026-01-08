class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
   var delimiterPattern = RegExp('[,\n]');

    if (numbers.startsWith('//')) {
      final delimiterEndIndex = numbers.indexOf('\n');
      final delimiter = numbers.substring(2, delimiterEndIndex);
      delimiterPattern = RegExp(RegExp.escape(delimiter));
      numbers = numbers.substring(delimiterEndIndex + 1);
    }

    final values = numbers.split(delimiterPattern).map(int.parse).toList();

    for (final value in values) {
      if (value < 0) {
        throw Exception('negatives not allowed');
      }
    }

    return values.reduce((sum, value) => sum + value);
  }
}
