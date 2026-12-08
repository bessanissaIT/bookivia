import 'package:bookivia/firebase_options.dart';
import 'package:bookivia/screens/home_screen.dart';
import 'package:bookivia/screens/login_screen.dart';
import 'package:bookivia/screens/otp_screen.dart';
import 'package:bookivia/screens/sign_up_screen.dart';
import 'package:bookivia/screens/welcome_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const Bookivia());
}

class Bookivia extends StatelessWidget {
  const Bookivia({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
routes: {
  WelcomeScreen.id: (context) => WelcomeScreen(),
  LoginScreen.id:(context) => LoginScreen(),
  SignUpScreen.id:(context) => SignUpScreen(),
  HomeScreen.id :(context) => HomeScreen(),
  OtpScreen.id: (context) => const OtpScreen(),
},
debugShowCheckedModeBanner: false,
initialRoute: WelcomeScreen.id,

    );
  }
}
