import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/screens/login_screen.dart';
import 'package:bookivia/screens/sign_up_screen.dart';
import 'package:bookivia/widgets/buttons/primary_button.dart';
import 'package:bookivia/widgets/buttons/secondary_button.dart';
import 'package:material_ui/material_ui.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  static String id = 'WelcomeScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Center(
                  child: Container(
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: kContainerColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.black12, width: 2),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(kLogo, height: 150),
                        SizedBox(height: 12),
                        Text(
                          'Bookivia',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: kPrimaryColor,
                          ),
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Borrow your favorite books easily and quickly, and keep track of every read in one calm place.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: kSecondaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              PrimaryButton(
                onPressed: () {
                  Navigator.pushNamed(context, LoginScreen.id);
                },
                title: 'Login',
              ),
              SizedBox(height: 12,),
              SecandoryButton(
                onPressed:(){
                  Navigator.pushNamed(context, SignUpScreen.id);
                },
                title: 'Create Account',
              )

            ],
          ),
        ),
      ),
    );
  }
}
