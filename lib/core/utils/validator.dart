class Validator {
  const Validator._();

  static String? required(String? value, {String fieldName = 'Field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName cannot be empty';
    }

    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email cannot be empty';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value)) {
      return 'Invalid email format';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Password cannot be empty';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    final hasDigit = value.contains(RegExp(r'[0-9]'));

    final hasLetter = value.contains(RegExp(r'[a-zA-Z]'));

    if (!hasDigit || !hasLetter) {
      return 'Password must contain both letters and numbers';
    }

    return null;
  }

  static String? confirmPassword(String? value, String originalPassword) {
    if (value == null || value.trim().isEmpty) {
      return 'Confirm password cannot be empty';
    }

    if (value != originalPassword) {
      return 'Passwords do not match';
    }

    return null;
  }
}
