class Validators {
  // ---------- الحدود ----------
  static const int nameMin = 3;
  static const int nameMax = 40;
  static const int phoneMax = 13; // +963 9xxxxxxxx
  static const int passwordMin = 6;
  static const int passwordMax = 32;

  // ---------- الاسم ----------
  static String? _name(String name) {
    if (name.isEmpty) return 'Full name is required';
    if (name.length < nameMin) return 'Name must be at least $nameMin characters';
    if (name.length > nameMax) return 'Name must be at most $nameMax characters';
    // لازم يبدأ بحرف (عربي أو إنجليزي) مو رقم ولا رمز
    if (!RegExp(r'^\p{L}', unicode: true).hasMatch(name)) {
      return 'Name must start with a letter';
    }
    // حروف ومسافات بس، بدون أرقام
    if (!RegExp(r'^[\p{L} .\-]+$', unicode: true).hasMatch(name)) {
      return 'Name can contain letters only';
    }
    return null;
  }

  // ---------- الرقم ----------
  // مقبول: 09xxxxxxxx (10 خانات) أو +9639xxxxxxxx (13 خانة)
  static String? _phone(String phone) {
    if (phone.isEmpty) return 'Phone number is required';
    if (phone.length > phoneMax) return 'Phone number is too long';
    if (!RegExp(r'^\+?[0-9]+$').hasMatch(phone)) {
      return 'Phone number must contain digits only';
    }
    if (!phone.startsWith('09') && !phone.startsWith('+963')) {
      return 'Phone number must start with 09 or +963';
    }
    if (!RegExp(r'^(09[0-9]{8}|\+9639[0-9]{8})$').hasMatch(phone)) {
      return 'Enter a valid number, e.g. 0912345678';
    }
    return null;
  }

  // ---------- كلمة السر ----------
  static String? _password(String password) {
    if (password.isEmpty) return 'Password is required';
    if (password.contains(' ')) return 'Password cannot contain spaces';
    if (password.length < passwordMin) {
      return 'At least $passwordMin characters';
    }
    if (password.length > passwordMax) {
      return 'At most $passwordMax characters';
    }
    if (!RegExp(r'[A-Za-z]').hasMatch(password) ||
        !RegExp(r'[0-9]').hasMatch(password)) {
      return 'Use letters and numbers';
    }
    return null;
  }

  // يوحّد الصيغتين لنفس الشكل: 09xxxxxxxx
  static String normalizePhone(String phone) {
    if (phone.startsWith('+963')) return '0${phone.substring(4)}';
    return phone;
  }

  // ---------- Login ----------
  static Map<String, String> login({
    required String phone,
    required String password,
  }) {
    final errors = <String, String>{};

    final phoneError = _phone(phone);
    if (phoneError != null) errors['phone'] = phoneError;

    // بالـ Login بس منتأكد مو فاضية، والباقي بيحكيه Firebase
   if (password.isEmpty) {
  errors['password'] = 'Password is required';
} else if (password.contains(' ')) {
  errors['password'] = 'Password cannot contain spaces';
}
    return errors;
  }

  // ---------- Sign Up ----------
  static Map<String, String> signUp({
    required String name,
    required String phone,
    required String password,
    required String confirm,
  }) {
    final errors = <String, String>{};

    final nameError = _name(name);
    if (nameError != null) errors['name'] = nameError;

    final phoneError = _phone(phone);
    if (phoneError != null) errors['phone'] = phoneError;

    final passError = _password(password);
    if (passError != null) errors['password'] = passError;

    if (confirm.isEmpty) {
      errors['confirm'] = 'Please confirm your password';
    } else if (password != confirm) {
      errors['confirm'] = 'Passwords do not match';
    }

    return errors;
  }
}