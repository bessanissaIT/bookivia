import 'package:bookivia/constants/constant.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  static String id = 'NotificationsScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        title: const Text('Notifications'),
      ),
      body: const Center(child: Text('No notifications yet')),
    );
  }
}