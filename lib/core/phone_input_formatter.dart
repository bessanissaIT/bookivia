import 'package:flutter/services.dart';

// بيحدد الطول الأقصى حسب البداية:
// 09xxxxxxxx   => 10 خانات
// +963xxxxxxxxx => 13 خانة
class PhoneInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // يبدأ بـ + بس لازم يكمل +963
    final maxLen = text.startsWith('+') ? 13 : 10;

    if (text.length > maxLen) return oldValue;
    return newValue;
  }
}