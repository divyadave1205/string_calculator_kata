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

    final values = numbers
        .split(delimiterPattern)
        .map(int.parse)
        .where((v) => v <= 1000) // <--- ignore numbers > 1000
        .toList();

    final negatives = values.where((v) => v < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception('negatives not allowed: ${negatives.join(',')}');
    }

    return values.reduce((sum, value) => sum + value);
  }
}
