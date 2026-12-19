import 'package:bookivia/core/validators.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

 String _toEmail(String phone) =>
    '${Validators.normalizePhone(phone)}@bookivia.com';

  Future<void> signup({
    required String phone,
    required String password,
    String? name,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: _toEmail(phone),
      password: password,
    );
    await _db.collection('users').doc(cred.user!.uid).set({
       'phone': Validators.normalizePhone(phone),
      'name': name,
      'role': 'user',
      'createdAt': FieldValue.serverTimestamp(), 
    });
  }
   Future<void> login({
    required String phone,
    required String password,
  }) async {
    await _auth.signInWithEmailAndPassword(
      email: _toEmail(phone),
      password: password,
    );
  }

  Future<void> logout() => _auth.signOut();
}
