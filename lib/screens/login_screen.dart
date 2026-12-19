import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/login_controller.dart';
import 'package:bookivia/core/app_snackbar.dart';
import 'package:bookivia/core/phone_input_formatter.dart';
import 'package:bookivia/core/validators.dart';
import 'package:bookivia/screens/home_screen.dart';
import 'package:bookivia/screens/main_shell.dart';
import 'package:bookivia/screens/sign_up_screen.dart';
import 'package:bookivia/widgets/buttons/primary_button.dart';
import 'package:bookivia/widgets/forms/custom_text_field.dart';
import 'package:bookivia/widgets/forms/field_label.dart';
import 'package:bookivia/widgets/forms/form_card.dart';
import 'package:bookivia/widgets/common/header.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static String id = 'LoginScreen';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _controller = LoginController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onLoginPressed() async {
    final error = await _controller.login();
    if (!mounted) return;

    if (error != null) {
      showAppMessage(context, error);
      return;
    }
    showAppMessage(context, 'Logged in successfully');
    // login_screen.dart
    Navigator.pushReplacementNamed(context, MainShell.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          // يعيد بناء الشاشة لما الـ controller يعمل notifyListeners
          child: ListenableBuilder(
            listenable: _controller,
            builder: (context, _) {
              return Column(
                children: [
                  AppHeader(),
                  const SizedBox(height: 16),
                  FormCard(
                    title: 'Log in',
                    subtitle: 'Enter your phone number and password to log in to your account.',
                    children: [
                      const FieldLabel('Phone Number'),
                      const SizedBox(height: 8),
                      CustomTextField(
                        title: 'Enter phone number',
                        controller: _controller.phoneController,
                        errorText: _controller.errors['phone'],
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9+]')),
                          PhoneInputFormatter(),
                        ],
                        prefixIcon: const Icon(Icons.phone, size: 20),
                      ),
                      const SizedBox(height: 20),
                      const FieldLabel('Password'),
                      const SizedBox(height: 8),
                      CustomTextField(
                        title: 'Enter Password',
                        controller: _controller.passwordController,
                        errorText: _controller.errors['password'],
                        obscureText: _controller.obscurePassword,
                        prefixIcon: const Icon(Icons.lock, size: 20),
                        suffixIcon: IconButton(
                          onPressed: _controller.toggleObscure,
                          icon: Icon(
                            _controller.obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            size: 20,
                          ),
                        ),
                        maxLength: Validators.passwordMax,
                      ),
                    ],
                  ),
                  const Spacer(),
                  PrimaryButton(
                    title: _controller.isLoading ? 'Please wait...' : 'Log In',
                    onPressed: _controller.isLoading ? () {} : _onLoginPressed,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account?",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF52607C),
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () =>
                            Navigator.pushNamed(context, SignUpScreen.id),
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: kPrimaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
