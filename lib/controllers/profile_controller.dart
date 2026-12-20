import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class ProfileController extends ChangeNotifier {
  ProfileController._();
  static final ProfileController instance = ProfileController._();

  final _db = FirebaseFirestore.instance;

  String name = '';
  String phone = '';

  String get initial => name.isEmpty ? '?' : name.characters.first.toUpperCase();

  DocumentReference<Map<String, dynamic>>? get _doc {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;
    return _db.collection('users').doc(uid);
  }

  Future<void> load() async {
    final doc = _doc;
    if (doc == null) return;
    try {
      final data = (await doc.get()).data();
      name = data?['name'] ?? '';
      phone = data?['phone'] ?? '';
      notifyListeners();
    } catch (e) {
      debugPrint('Profile load error: $e');
    }
  }

  /// يرجع null إذا نجح، أو نص الخطأ
  Future<String?> updateName(String newName) async {
    final value = newName.trim();
    if (value.length < 3) return 'Name must be at least 3 characters';
    if (value.length > 40) return 'Name must be at most 40 characters';
    if (!RegExp(r'^\p{L}[\p{L} .\-]*$', unicode: true).hasMatch(value)) {
      return 'Name must start with a letter and contain letters only';
    }

    final doc = _doc;
    if (doc == null) return 'Please log in again';
    try {
      await doc.update({'name': value});
      name = value;
      notifyListeners();
      return null;
    } catch (e) {
      return 'Could not update the name, please try again';
    }
  }

  void reset() {
    name = '';
    phone = '';
    notifyListeners();
  }
}