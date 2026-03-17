String formatText(String input) {
  List<String> words = input.split(' ');
  List<String> lines = [];
  for (int i = 0; i < words.length; i += 5) {
    int end = (i + 5 < words.length) ? i + 5 : words.length;
    lines.add(words.sublist(i, end).join(' '));
  }
  return lines.join('\n');
}
