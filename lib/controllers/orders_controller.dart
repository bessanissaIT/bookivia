import 'dart:async';

import 'package:bookivia/models/order.dart';
import 'package:bookivia/services/order_service.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class OrdersController extends ChangeNotifier {
  OrdersController._();
  static final OrdersController instance = OrdersController._();
  StreamSubscription<List<Order>>? _sub;


  final _service = OrderService();

  List<Order> orders = [];
  bool isLoading = false;
  bool showArchive = false;

  List<Order> get visibleOrders =>
      orders.where((o) => o.isCurrent != showArchive).toList();

 void start() {
  _sub?.cancel();
  isLoading = true;
  _sub = _service.watchMyOrders().listen(
    (data) {
      orders = data;
      isLoading = false;
      notifyListeners();
    },
    onError: (e) {
      debugPrint('Orders stream error: $e');
      isLoading = false;
      notifyListeners();
    },
  );
}

// عند تسجيل الخروج
void reset() {
  _sub?.cancel();
  _sub = null;
  orders = [];
  showArchive = false;
  isLoading = false;
  notifyListeners();
}

  void selectTab(bool archive) {
    showArchive = archive;
    notifyListeners();
  }

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  String formatDate(DateTime d) {
    final day = d.day.toString().padLeft(2, '0');
    return '${_months[d.month - 1]} $day, ${d.year}';
  }
}