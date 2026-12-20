import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/cart_controller.dart';
import 'package:bookivia/controllers/favorites_controller.dart';
import 'package:bookivia/controllers/notifications_controller.dart';
import 'package:bookivia/controllers/orders_controller.dart';
import 'package:bookivia/screens/favorites_tab.dart';
import 'package:bookivia/screens/home_screen.dart';
import 'package:bookivia/screens/orders_screen.dart';
import 'package:bookivia/screens/profile_tab.dart';
import 'package:bookivia/widgets/home/app_bottom_nav.dart';
import 'package:material_ui/material_ui.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  static String id = 'MainShell';

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

@override
void initState() {
  super.initState();
  CartController.instance.load();
  OrdersController.instance.start();
 NotificationsController.instance.start(); // بيبدأ الاستماع
 FavoritesController.instance.load();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: IndexedStack(
        index: _index,
        children: const [
          HomeScreen(),
          OrdersScreen(),
          FavoritesTab(),
          ProfileTab(),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}