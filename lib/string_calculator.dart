class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
   RegExp delimiterPattern = RegExp('[,\n]');

    if (numbers.startsWith('//')) {
      final delimiterEndIndex = numbers.indexOf('\n');
      String delimiterPart = numbers.substring(2, delimiterEndIndex);

      // Multiple delimiters in brackets
      if (delimiterPart.contains('][')) {
        final delimiters = RegExp(r'\[(.*?)\]')
            .allMatches(delimiterPart)
            .map((m) => RegExp.escape(m.group(1)!))
            .toList();
        delimiterPattern = RegExp(delimiters.join('|'));
      } else if (delimiterPart.startsWith('[') && delimiterPart.endsWith(']')) {
        // Single delimiter in brackets
        delimiterPart = delimiterPart.substring(1, delimiterPart.length - 1);
        delimiterPattern = RegExp(RegExp.escape(delimiterPart));
      } else {
        // Single char delimiter without brackets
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

    return values.reduce((sum, value) => sum + value);
  }
}
