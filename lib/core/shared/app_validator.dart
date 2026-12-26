class AppValidator {
  static String? passwordValidator(String? value, {int minLength = 8}) {
    final text = value ?? '';
    if (text.isEmpty) {
      return 'Password is required';
    }
    if (text.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    if (!RegExp(r'[A-Z]').hasMatch(text)) {
      return 'Include at least one uppercase letter';
    }
    if (!RegExp(r'[a-z]').hasMatch(text)) {
      return 'Include at least one lowercase letter';
    }
    if (!RegExp(r'[0-9]').hasMatch(text)) {
      return 'Include at least one number';
    }
    return null;
  }

  static String? nameValidator(String? value, {int minLength = 3}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Name is required';
    }
    if (trimmed.length < minLength) {
      return 'Name must be at least $minLength characters';
    }
    final validNameRegex = RegExp(r"^[a-zA-Z\u0600-\u06FF0-9_ ]+$");
    if (!validNameRegex.hasMatch(trimmed)) {
      return 'Enter a valid name without special symbols';
    }
    return null;
  }

  static String? emailValidator(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegex.hasMatch(trimmed)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? confirmPasswordValidator(
    String? value,
    String? originalPassword,
  ) {
    final text = value ?? '';
    if (text.isEmpty) {
      return 'Please confirm your password';
    }
    if (text != (originalPassword ?? '')) {
      return 'Passwords do not match';
    }
    return null;
  }

  static String? verifyOtpCodeValidator(String? value) {
    if (value == null || value.length != 6) {
      return 'Please enter 6-digit code';
    }
    return null;
  }

  static String? phoneValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your mobile number';
    }
    final cleaned = value.trim().replaceAll(RegExp(r'[\s\-()]'), '');
    final phoneRegex = RegExp(r'^\+?[0-9]{8,15}$');
    if (!phoneRegex.hasMatch(cleaned)) {
      return 'Please enter a valid mobile number';
    }
    return null;
  }

  // 2. Date Of Birth Validator (DD / MM / YYYY)
  static String? dateOfBirthValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your date of birth';
    }
    final cleaned = value.replaceAll(' ', '');
    final dateRegex = RegExp(r'^(\d{2})/(\d{2})/(\d{4})$');
    final match = dateRegex.firstMatch(cleaned);

    if (match == null) {
      return 'Use format DD/MM/YYYY';
    }

    final day = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final year = int.parse(match.group(3)!);

    if (month < 1 || month > 12) {
      return 'Invalid month';
    }

    final now = DateTime.now();
    if (year < 1900 || year > now.year) {
      return 'Invalid year';
    }

    final parsedDate = DateTime(year, month, day);
    if (parsedDate.year != year ||
        parsedDate.month != month ||
        parsedDate.day != day) {
      return 'Invalid date';
    }

    if (parsedDate.isAfter(now)) {
      return 'Date of birth cannot be in the future';
    }

    return null;
  }
}
