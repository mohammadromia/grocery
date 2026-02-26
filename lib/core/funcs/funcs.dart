String extractNumbers(String? input) {
  if (input == null) return '0';
  
  final matches = RegExp(r'\d+').allMatches(input);
  
  return matches.map((m) => m.group(0)).join('');
}