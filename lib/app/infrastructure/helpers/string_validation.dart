class StringValidation {
  static bool hasFiveRepeatingCharacters(String input) {
    final regex = RegExp(r'(.)\1{4}');
    return regex.hasMatch(input);
  }
}
