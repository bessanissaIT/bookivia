import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/cart_controller.dart';
import 'package:bookivia/controllers/favorites_controller.dart';
import 'package:bookivia/controllers/notifications_controller.dart';
import 'package:bookivia/controllers/orders_controller.dart';
import 'package:bookivia/controllers/profile_controller.dart';
import 'package:bookivia/controllers/tab_controller.dart';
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
 

@override
void initState() {
  super.initState();
  AppTabs.reset();
  CartController.instance.load();
  OrdersController.instance.start();
 NotificationsController.instance.start(); // بيبدأ الاستماع
 FavoritesController.instance.load();
 ProfileController.instance.load();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: ValueListenableBuilder<int>(
  valueListenable: AppTabs.index,
  builder: (context, index, _) => IndexedStack(
    index: index,
    children: const [
      HomeScreen(),
      OrdersScreen(),
      FavoritesTab(),
      ProfileTab(),
    ],
  ),
),
bottomNavigationBar: ValueListenableBuilder<int>(
  valueListenable: AppTabs.index,
  builder: (context, index, _) => AppBottomNav(
    currentIndex: index,
    onTap: (i) => AppTabs.select(i),
  ),
),
    );
  }
}