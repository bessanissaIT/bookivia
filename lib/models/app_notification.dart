enum NotificationType { shipped, reminder, confirmed }

class AppNotification {
  final String id; // ثابت، مثل: shipped_<orderId>
  final NotificationType type;
  final String title;
  final String body;
  final DateTime time;

  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.time,
  });
}