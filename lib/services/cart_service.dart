import 'package:bookivia/models/cart_item.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CartService {
  final _db = FirebaseFirestore.instance;

  DocumentReference<Map<String, dynamic>>? get _doc {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;
    return _db.collection('carts').doc(uid);
  }

  Future<List<CartItem>> load() async {
    final doc = _doc;
    if (doc == null) return [];
    final snap = await doc.get();
    final data = snap.data();
    if (data == null) return [];
    return (data['items'] as List? ?? [])
        .map((e) => CartItem.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> save(List<CartItem> items) async {
    final doc = _doc;
    if (doc == null) return;
    await doc.set({'items': items.map((i) => i.toMap()).toList()});
  }
}