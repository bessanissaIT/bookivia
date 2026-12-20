import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/notifications_controller.dart';
import 'package:bookivia/widgets/common/square_icon_button.dart';
import 'package:bookivia/widgets/notifications/notification_card.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  static String id = 'NotificationsScreen';

  @override
  Widget build(BuildContext context) {
    final controller = NotificationsController.instance;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            final items = controller.items;

            return Column(
              children: [
                // ---------- الهيدر ----------
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: SquareIconButton(
                          icon: Icons.arrow_back,
                          onTap: () => Navigator.pop(context),
                        ),
                      ),
                      const Text(
                        'Notifications',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: kPrimaryColor,
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: items.isEmpty ? null : controller.clearAll,
                          child: Text(
                            'Clear all',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: items.isEmpty
                                  ? Colors.black38
                                  : kPrimaryColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ---------- القائمة ----------
                Expanded(
                  child: items.isEmpty
                      ? const Center(child: Text('No notifications yet'))
                      : ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: items.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 14),
                          itemBuilder: (context, index) {
                            final n = items[index];
                            return Dismissible(
                              key: ValueKey(n.id),
                              direction: DismissDirection.endToStart,
                              onDismissed: (_) => controller.dismiss(n.id),
                              background: Container(
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.only(right: 20),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFB3261E),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.white,
                                ),
                              ),
                              child: NotificationCard(notification: n),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}