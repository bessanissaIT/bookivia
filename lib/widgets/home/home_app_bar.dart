import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/widgets/common/badge_icon_button.dart';
import 'package:material_ui/material_ui.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({
    super.key,
    required this.cartCount,
    required this.onCartTap,
    required this.onNotificationsTap,
    required this.hasNotifications,
  });

  final int cartCount;
  final VoidCallback onCartTap;
  final VoidCallback onNotificationsTap;
  final bool hasNotifications;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: kBackgroundColor,
      toolbarHeight: 64,
      titleSpacing: 20,
      title: Row(
        children: [
          Image.asset(kLogo, width: 40, height: 40),
          const SizedBox(width: 8),
          const Text(
            'Bookivia',
            style: TextStyle(
              color: kPrimaryColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      actions: [
        BadgeIconButton(
          icon: Icons.shopping_cart_outlined,
          count: cartCount,
          onTap: onCartTap,
        ),
        const SizedBox(width: 12),
        BadgeIconButton(
          icon: Icons.notifications_none,
          showDot: hasNotifications,
          onTap: onNotificationsTap,
        ),
        const SizedBox(width: 20),
      ],
    );
  }
}