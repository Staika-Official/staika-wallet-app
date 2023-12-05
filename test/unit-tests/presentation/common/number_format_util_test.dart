String removeTrailingZero(String number) {
  if (number == '0') return number;
  if (number.contains('.')) {
    List<String> parts = number.split('.');
    if (parts.length == 2) {
      String decimalPart = parts[1].replaceAll(RegExp(r'0+$'), '');
      return '${parts[0]}.${decimalPart.isEmpty ? '0' : decimalPart}';
    }
  }
  return number;
}

void main() {
  print(removeTrailingZero('50.124300123400000'));
  print(removeTrailingZero('50.000'));
  print(removeTrailingZero('50.010'));
  print(removeTrailingZero('50'));
}
