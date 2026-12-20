import 'dart:convert';

import 'package:bookivia/controllers/orders_controller.dart';
import 'package:bookivia/models/app_notification.dart';
import 'package:bookivia/models/order.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationsController extends ChangeNotifier {
  NotificationsController._() {
    OrdersController.instance.addListener(_onOrdersChanged);
  }
  static final NotificationsController instance = NotificationsController._();

  static const int reminderDays = 3;

  List<AppNotification> items = [];

  // آخر حالة شفناها لكل طلب: orderId -> status
  final Map<String, String> _seenStatus = {};
  bool _loaded = false;

  int get count => items.length;

  String? get _uid => FirebaseAuth.instance.currentUser?.uid;
  String get _itemsKey => 'notifications_$_uid';
  String get _seenKey => 'notif_seen_$_uid';

  // ---------- تحميل المخزّن ----------
  Future<void> _loadStored() async {
    if (_uid == null) return;
    final prefs = await SharedPreferences.getInstance();

    final raw = prefs.getString(_itemsKey);
    items = raw == null
        ? []
        : (jsonDecode(raw) as List)
            .map((e) => AppNotification.fromMap(Map<String, dynamic>.from(e)))
            .toList();

    final seenRaw = prefs.getString(_seenKey);
    _seenStatus
      ..clear()
      ..addAll(seenRaw == null
          ? {}
          : Map<String, String>.from(jsonDecode(seenRaw) as Map));

    _loaded = true;
  }

  Future<void> _persist() async {
    if (_uid == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _itemsKey,
      jsonEncode(items.map((n) => n.toMap()).toList()),
    );
    await prefs.setString(_seenKey, jsonEncode(_seenStatus));
  }

  // ---------- أي تغيير بالطلبات ----------
  Future<void> _onOrdersChanged() async {
    final orders = OrdersController.instance.orders;
    if (_uid == null || orders.isEmpty) return;

    if (!_loaded) await _loadStored();

    var changed = false;
    final now = DateTime.now();

    for (final order in orders) {
      final last = _seenStatus[order.id];
      final current = order.status.name;

      // أول مرة بنشوف هالطلب: إشعار تأكيد (أو الحالة الحالية)
      // الحالة تغيّرت: إشعار للحالة الجديدة
      if (last != current) {
        final n = _notificationFor(order, now);
        if (n != null) {
          items.add(n);
          changed = true;
        }
        _seenStatus[order.id] = current;
        changed = true;
      }

      // تذكيرات الإرجاع (مرة لكل كتاب)
      if (order.status == OrderStatus.shipped) {
        for (final item in order.items) {
          final daysLeft = item.returnDate.difference(now).inDays;
          final id = 'reminder_${order.id}_${item.bookId}';
          if (daysLeft <= reminderDays && !items.any((n) => n.id == id)) {
            items.add(_reminderFor(id, item, daysLeft, now));
            changed = true;
          }
        }
      }
    }

    if (changed) {
      items.sort((a, b) => b.time.compareTo(a.time));
      notifyListeners();
      await _persist();
    }
  }

  AppNotification? _notificationFor(Order order, DateTime now) {
    final ref = order.displayId;

    switch (order.status) {
      case OrderStatus.preparing:
        return AppNotification(
          id: 'confirmed_${order.id}',
          type: NotificationType.confirmed,
          title: 'Order #$ref Confirmed',
          body: 'We are preparing ${_titles(order)} for dispatch.',
          time: order.date,
        );
      case OrderStatus.shipped:
        return AppNotification(
          id: 'shipped_${order.id}',
          type: NotificationType.shipped,
          title: 'Order #$ref Shipped',
          body: 'Your borrowed books are on the way to ${order.street}.',
          time: now,
        );
      case OrderStatus.received:
        return null; // ما في إشعار للاستلام
    }
  }

  AppNotification _reminderFor(
    String id,
    OrderItem item,
    int daysLeft,
    DateTime now,
  ) {
    final text = daysLeft < 0
        ? 'is overdue. Please return it as soon as possible.'
        : daysLeft == 0
            ? 'is due back today.'
            : 'is due back in $daysLeft ${daysLeft == 1 ? 'day' : 'days'}.';

    return AppNotification(
      id: id,
      type: NotificationType.reminder,
      title: 'Return Reminder',
      body: '${item.title} $text',
      time: now,
    );
  }

  String _titles(Order order) {
    if (order.items.isEmpty) return 'your books';
    final first = order.items.first.title;
    return order.items.length == 1
        ? first
        : '$first and ${order.items.length - 1} more';
  }

  // ---------- حذف ----------
  Future<void> dismiss(String id) async {
    items.removeWhere((n) => n.id == id);
    notifyListeners();
    await _persist();
  }

  Future<void> clearAll() async {
    items = [];
    notifyListeners();
    await _persist();
  }

  // عند الخروج: بنفرّغ الذاكرة بس، والمخزّن بيضل لهالمستخدم
  void reset() {
    items = [];
    _seenStatus.clear();
    _loaded = false;
    notifyListeners();
  }

  // بتنادى بعد تسجيل الدخول لعرض المخزّن حتى قبل وصول الطلبات
  Future<void> start() async {
    await _loadStored();
    notifyListeners();
  }
}