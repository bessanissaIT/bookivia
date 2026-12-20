import 'dart:convert';

import 'package:bookivia/models/book.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesController extends ChangeNotifier {
  FavoritesController._();
  static final FavoritesController instance = FavoritesController._();

  final List<Book> items = [];

  int get count => items.length;

  String? get _uid => FirebaseAuth.instance.currentUser?.uid;
  String get _key => 'favorites_$_uid';

  bool isFavorite(Book book) => items.any((b) => b.id == book.id);

  // بتنادى مرة عند فتح التطبيق بعد تسجيل الدخول
  Future<void> load() async {
    if (_uid == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      items.clear();
      if (raw != null) {
        for (final e in jsonDecode(raw) as List) {
          final map = Map<String, dynamic>.from(e);
          items.add(Book.fromMap(map['id'] as String, map));
        }
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Favorites load error: $e');
    }
  }

  Future<void> _save() async {
    if (_uid == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = items.map((b) => {'id': b.id, ...b.toMap()}).toList();
      await prefs.setString(_key, jsonEncode(data));
    } catch (e) {
      debugPrint('Favorites save error: $e');
    }
  }

  void toggle(Book book) {
    final i = items.indexWhere((b) => b.id == book.id);
    if (i == -1) {
      items.insert(0, book); // الأحدث أولاً
    } else {
      items.removeAt(i);
    }
    notifyListeners();
    _save();
  }

  // عند الخروج: بنفرّغ الذاكرة بس، والمخزّن بيضل لهالمستخدم
  void reset() {
    items.clear();
    notifyListeners();
  }
}