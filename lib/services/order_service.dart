import 'package:bookivia/models/order.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import 'package:firebase_auth/firebase_auth.dart';

class OrderService {
  final _db = FirebaseFirestore.instance;

  /// بيحفظ الطلب وبيرجعه ومعه الـ id
  Future<Order> createOrder(Order order) async {
    final ref = _db.collection('orders').doc();
    await ref.set(order.toMap());
    return order.withId(ref.id);
  }

  Future<List<Order>> getMyOrders() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return [];

    final snap =
        await _db.collection('orders').where('userId', isEqualTo: uid).get();

    final orders = snap.docs.map((d) => Order.fromMap(d.id, d.data())).toList();
    // الأحدث أولاً (بنرتب هون لنتجنب إنشاء Index)
    orders.sort((a, b) => b.date.compareTo(a.date));
    return orders;
  }
  Stream<List<Order>> watchMyOrders() {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (uid == null) return const Stream.empty();

  return _db
      .collection('orders')
      .where('userId', isEqualTo: uid)
      .snapshots()
      .map((snap) {
    final orders =
        snap.docs.map((d) => Order.fromMap(d.id, d.data())).toList();
    orders.sort((a, b) => b.date.compareTo(a.date));
    return orders;
  });
}
}