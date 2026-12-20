import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/cart_controller.dart';
import 'package:bookivia/controllers/favorites_controller.dart';
import 'package:bookivia/controllers/notifications_controller.dart';
import 'package:bookivia/controllers/orders_controller.dart';
import 'package:bookivia/controllers/profile_controller.dart';
import 'package:bookivia/controllers/tab_controller.dart';
import 'package:bookivia/core/app_snackbar.dart';
import 'package:bookivia/screens/notifications_screen.dart';
import 'package:bookivia/screens/welcome_screen.dart';
import 'package:bookivia/services/auth_service.dart';
import 'package:bookivia/widgets/profile/edit_name_dialog.dart';
import 'package:bookivia/widgets/profile/profile_header_card.dart';
import 'package:bookivia/widgets/profile/profile_menu_item.dart';
import 'package:material_ui/material_ui.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  Future<void> _logout(BuildContext context) async {
    CartController.instance.reset();
    OrdersController.instance.reset();
    NotificationsController.instance.reset();
    FavoritesController.instance.reset();
    ProfileController.instance.reset();
    AppTabs.reset();

    await AuthService().logout();
    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(
      context,
      WelcomeScreen.id,
      (route) => false,
    );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Log out'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Log out'),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) _logout(context);
  }

 Future<void> _editName(BuildContext context) async {
  final profile = ProfileController.instance;

  final newName = await showDialog<String>(
    context: context,
    builder: (_) => EditNameDialog(initialName: profile.name),
  );

  if (newName == null) return;
  final error = await profile.updateName(newName);
  if (!context.mounted) return;
  showAppMessage(context, error ?? 'Name updated');
}

  @override
  Widget build(BuildContext context) {
    final profile = ProfileController.instance;

    return SafeArea(
      child: SingleChildScrollView(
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
            const SizedBox(height: 20),
            ListenableBuilder(
              listenable: profile,
              builder: (context, _) => ProfileHeaderCard(
                name: profile.name,
                phone: profile.phone,
                initial: profile.initial,
                onEdit: () => _editName(context),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: kContainerColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black12, width: 1.5),
              ),
              child: Column(
                children: [
                  ProfileMenuItem(
                    icon: Icons.receipt_long_outlined,
                    title: 'My Orders',
                  onTap: () => AppTabs.openFromProfile(1),
                  ),
                  const Divider(height: 1, color: Colors.black12),
                  ProfileMenuItem(
                    icon: Icons.favorite_border,
                    title: 'Favorites',
                  onTap: () => AppTabs.openFromProfile(2),
                  ),
                  const Divider(height: 1, color: Colors.black12),
                  ProfileMenuItem(
                    icon: Icons.notifications_none,
                    title: 'Notifications',
                    onTap: () => Navigator.pushNamed(
                      context,
                      NotificationsScreen.id,
                    ),
                  ),
                  const Divider(height: 1, color: Colors.black12),
                  ProfileMenuItem(
                    icon: Icons.logout,
                    title: 'Logout',
                    isDestructive: true,
                    onTap: () => _confirmLogout(context),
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