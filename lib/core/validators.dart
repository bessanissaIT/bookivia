class Validators {
  static Map<String, String> login({
    required String phone,
    required String password,
  }) {
    final errors = <String, String>{};
    if (phone.isEmpty) errors['phone'] = 'Phone number is required';
    if (password.isEmpty) errors['password'] = 'Password is required';
    return errors;
  }

  static Map<String, String> signUp({
    required String name,
    required String phone,
    required String password,
    required String confirm,
  }) {
    final errors = <String, String>{};

    if (name.isEmpty) errors['name'] = 'Full name is required';

    if (phone.isEmpty) {
      errors['phone'] = 'Phone number is required';
    } else if (!RegExp(r'^[0-9]+$').hasMatch(phone)) {
      errors['phone'] = 'Digits only';
    }

    if (password.isEmpty) {
      errors['password'] = 'Password is required';
    } else if (password.length < 6) {
      errors['password'] = 'At least 6 characters';
    }

    if (confirm.isEmpty) {
      errors['confirm'] = 'Please confirm your password';
    } else if (password != confirm) {
      errors['confirm'] = 'Passwords do not match';
    }

    return errors;
  }
}