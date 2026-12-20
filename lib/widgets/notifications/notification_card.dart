import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/models/app_notification.dart';
import 'package:bookivia/widgets/common/info_card.dart';
import 'package:bookivia/widgets/notifications/time_ago.dart';
import 'package:material_ui/material_ui.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({super.key, required this.notification, this.onTap});

  final AppNotification notification;
  final VoidCallback? onTap;

  IconData get _icon {
    switch (notification.type) {
      case NotificationType.shipped:
        return Icons.local_shipping;
      case NotificationType.reminder:
        return Icons.event_repeat;
      case NotificationType.confirmed:
        return Icons.inventory_2_outlined;
    }
  }

  Color get _bg {
    switch (notification.type) {
      case NotificationType.shipped:
        return const Color(0xFFC4410C);
      case NotificationType.reminder:
        return kPrimaryColor;
      case NotificationType.confirmed:
        return Colors.white;
    }
  }

  Color get _iconColor =>
      notification.type == NotificationType.confirmed
          ? kPrimaryColor
          : Colors.white;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: InfoCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: _bg,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black12),
              ),
              child: Icon(_icon, size: 22, color: _iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        timeAgo(notification.time),
                        style: const TextStyle(
                          fontSize: 12,
                          color: kSecondaryColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notification.body,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.35,
                      color: kSecondaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}