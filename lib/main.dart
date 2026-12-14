import 'package:bookivia/firebase_options.dart';
import 'package:bookivia/screens/cart_screen.dart';
import 'package:bookivia/screens/delivery_screen.dart';
import 'package:bookivia/screens/home_screen.dart';
import 'package:bookivia/screens/login_screen.dart';
import 'package:bookivia/screens/main_shell.dart';
import 'package:bookivia/screens/notifications_screen.dart';
import 'package:bookivia/screens/order_details_screen.dart';
import 'package:bookivia/screens/otp_screen.dart';
import 'package:bookivia/screens/review_screen.dart';
import 'package:bookivia/screens/sign_up_screen.dart';
import 'package:bookivia/screens/welcome_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:bookivia/screens/search_screen.dart';
import 'package:bookivia/screens/category_books_screen.dart';
import 'package:bookivia/screens/book_details_screen.dart';
import 'package:bookivia/screens/see_all_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const Bookivia());
}

class Bookivia extends StatelessWidget {
  const Bookivia({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        WelcomeScreen.id: (context) => WelcomeScreen(),
        LoginScreen.id: (context) => LoginScreen(),
        SignUpScreen.id: (context) => SignUpScreen(),
        HomeScreen.id: (context) => HomeScreen(),
        OtpScreen.id: (context) => const OtpScreen(),
        SearchScreen.id: (context) => const SearchScreen(),
        CategoryBooksScreen.id: (context) => const CategoryBooksScreen(),
        BookDetailsScreen.id: (context) => const BookDetailsScreen(),
        SeeAllScreen.id: (context) => const SeeAllScreen(),
        CartScreen.id: (context) => const CartScreen(),
        NotificationsScreen.id: (context) => const NotificationsScreen(),
         DeliveryScreen.id: (context) => const DeliveryScreen(),
           ReviewScreen.id: (context) => const ReviewScreen(),
            MainShell.id: (context) => const MainShell(),
             OrderDetailsScreen.id: (context) => const OrderDetailsScreen(),
      },
      debugShowCheckedModeBanner: false,
      initialRoute: WelcomeScreen.id,
    );
  }
}
