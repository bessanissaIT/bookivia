import 'package:bookivia/controllers/orders_controller.dart';
import 'package:bookivia/models/app_notification.dart';
import 'package:bookivia/models/order.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationsController extends ChangeNotifier {
  NotificationsController._() {
    // أي تغيير بالطلبات بيعيد توليد الإشعارات
    OrdersController.instance.addListener(_rebuild);
    _loadDismissed();
  }
  static final NotificationsController instance = NotificationsController._();

  static const _prefsKey = 'dismissed_notifications';
  static const int reminderDays = 3;

  final Set<String> _dismissed = {};
  List<AppNotification> items = [];

  int get count => items.length;

  Future<void> _loadDismissed() async {
    final prefs = await SharedPreferences.getInstance();
    _dismissed.addAll(prefs.getStringList(_prefsKey) ?? []);
    _rebuild();
  }

  Future<void> _saveDismissed() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_prefsKey, _dismissed.toList());
  }

  void _rebuild() {
    final now = DateTime.now();
    final list = <AppNotification>[];

    for (final order in OrdersController.instance.orders) {
      final ref = order.displayId;

      // تأكيد الطلب
      if (order.status == OrderStatus.preparing) {
        list.add(AppNotification(
          id: 'confirmed_${order.id}',
          type: NotificationType.confirmed,
          title: 'Order #$ref Confirmed',
          body: 'We are preparing ${_titles(order)} for dispatch.',
          time: order.date,
        ));
      }

      // تم الإرسال
      if (order.status == OrderStatus.shipped) {
        list.add(AppNotification(
          id: 'shipped_${order.id}',
          type: NotificationType.shipped,
          title: 'Order #$ref Shipped',
          body: 'Your borrowed books are on the way to ${order.street}.',
          time: order.date,
        ));

        // تذكير بالإرجاع لكل كتاب قرّب موعده
        for (final item in order.items) {
          final daysLeft = item.returnDate.difference(now).inDays;
          if (daysLeft <= reminderDays) {
            final text = daysLeft < 0
                ? 'is overdue. Please return it as soon as possible.'
                : daysLeft == 0
                    ? 'is due back today.'
                    : 'is due back in $daysLeft ${daysLeft == 1 ? 'day' : 'days'}.';
            list.add(AppNotification(
              id: 'reminder_${order.id}_${item.bookId}',
              type: NotificationType.reminder,
              title: 'Return Reminder',
              body: '${item.title} $text',
              time: item.returnDate.subtract(
                const Duration(days: reminderDays),
              ),
            ));
          }
        }
      }
    }

    list.removeWhere((n) => _dismissed.contains(n.id));
    // الأحدث أولاً (ما منعرض إشعار بوقت بالمستقبل)
    for (var i = 0; i < list.length; i++) {
      if (list[i].time.isAfter(now)) {
        list[i] = AppNotification(
          id: list[i].id,
          type: list[i].type,
          title: list[i].title,
          body: list[i].body,
          time: now,
        );
      }
    }
    list.sort((a, b) => b.time.compareTo(a.time));

    items = list;
    notifyListeners();
  }

  String _titles(Order order) {
    if (order.items.isEmpty) return 'your books';
    final first = order.items.first.title;
    return order.items.length == 1
        ? first
        : '$first and ${order.items.length - 1} more';
  }

  Future<void> dismiss(String id) async {
    _dismissed.add(id);
    items.removeWhere((n) => n.id == id);
    notifyListeners();
    await _saveDismissed();
  }

  Future<void> clearAll() async {
    _dismissed.addAll(items.map((n) => n.id));
    items = [];
    notifyListeners();
    await _saveDismissed();
  }

  // عند الخروج: بنفرّغ القائمة بس، والمحذوف بيضل مخزّن
  void reset() {
    items = [];
    notifyListeners();
  }
}