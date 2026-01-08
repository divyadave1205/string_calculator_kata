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

    final parts = numbers.split(delimiterPattern);
    return parts.map(int.parse).reduce((sum, value) => sum + value);
  }
}
