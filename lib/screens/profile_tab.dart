import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/favorites_controller.dart';
import 'package:bookivia/controllers/notifications_controller.dart';
import 'package:bookivia/screens/welcome_screen.dart';
import 'package:bookivia/services/auth_service.dart';
import 'package:bookivia/widgets/buttons/primary_button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:bookivia/controllers/cart_controller.dart';
import 'package:bookivia/controllers/orders_controller.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  Future<void> _logout(BuildContext context) async {
    CartController.instance.reset();
OrdersController.instance.reset();
NotificationsController.instance.reset();
FavoritesController.instance.reset();
await AuthService().logout();
    await AuthService().logout();
    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(
      context,
      WelcomeScreen.id,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Profile',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: kPrimaryColor,
              ),
            ),
            const Spacer(),
            PrimaryButton(title: 'Log Out', onPressed: () => _logout(context)),
          ],
        ),
      ),
    );
  }
}