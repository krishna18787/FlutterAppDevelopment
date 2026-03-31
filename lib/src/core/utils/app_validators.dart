final class AppValidators {
  const AppValidators._();

  static bool isValidEmail(String value) {
    return RegExp(
      r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
    ).hasMatch(value.trim());
  }

  static bool isStrongPassword(String value) {
    return value.trim().length >= 8;
  }

  static bool isNotEmpty(String value) {
    return value.trim().isNotEmpty;
  }
}
