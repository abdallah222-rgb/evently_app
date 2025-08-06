extension CleanString on String {
  /// Removes all spaces from the string
  String removeAllSpaces() {
    return replaceAll(' ', '');
  }

  /// Removes leading, trailing, and extra internal spaces (like a "clean input")
  String removeExtraSpaces() {
    return trim().replaceAll(RegExp(r'\s+'), ' ');
  }
}
