import 'package:flutter/foundation.dart';

// رقم التاب الحالي بـ MainShell (0 Home, 1 Orders, 2 Favorites, 3 Profile)
class AppTabs {
  static final ValueNotifier<int> index = ValueNotifier<int>(0);

  // true لما التاب انفتح من Profile، فبيظهر سهم الرجوع
  static final ValueNotifier<bool> fromProfile = ValueNotifier<bool>(false);

  // فتح تاب من Profile
  static void openFromProfile(int tab) {
    fromProfile.value = true;
    index.value = tab;
  }

  // رجوع لـ Profile
  static void backToProfile() {
    fromProfile.value = false;
    index.value = 3;
  }

  // تنقل عادي من الشريط السفلي: بيلغي السهم
  static void select(int tab) {
    fromProfile.value = false;
    index.value = tab;
  }

  static void reset() {
    fromProfile.value = false;
    index.value = 0;
  }
}