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

  Map<String, dynamic> toMap() => {
        'id': id,
        'type': type.name,
        'title': title,
        'body': body,
        'time': time.millisecondsSinceEpoch,
      };

  factory AppNotification.fromMap(Map<String, dynamic> map) {
    return AppNotification(
      id: map['id'] as String,
      type: NotificationType.values.firstWhere(
        (t) => t.name == map['type'],
        orElse: () => NotificationType.confirmed,
      ),
      title: map['title'] as String,
      body: map['body'] as String,
      time: DateTime.fromMillisecondsSinceEpoch(map['time'] as int),
    );
  }
}