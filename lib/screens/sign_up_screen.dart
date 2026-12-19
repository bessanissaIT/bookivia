import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/sign_up_controller.dart';
import 'package:bookivia/core/app_snackbar.dart';
import 'package:bookivia/core/phone_input_formatter.dart';
import 'package:bookivia/core/validators.dart';
import 'package:bookivia/screens/login_screen.dart';
import 'package:bookivia/screens/otp_screen.dart';
import 'package:bookivia/widgets/buttons/primary_button.dart';
import 'package:bookivia/widgets/forms/custom_text_field.dart';
import 'package:bookivia/widgets/forms/field_label.dart';
import 'package:bookivia/widgets/forms/form_card.dart';
import 'package:bookivia/widgets/common/header.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  static String id = 'SignUpScreen';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _controller = SignUpController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onSignUpPressed() async {
    final data = _controller.validate();
    if (data == null) {
      showAppMessage(context, 'Please fix the highlighted fields');
      return;
    }
    // بينتقل للـ OTP ومعه البيانات
    Navigator.pushNamed(context, OtpScreen.id, arguments: data);
  }

  @override
  Widget build(BuildContext context) {
    // Height of the keyboard (0 when it is hidden)
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      // false => the body is NOT resized, so the keyboard covers the button.
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) {
            return Column(
              children: [
                // ---------- Scrollable form ----------
                Expanded(
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    // Extra bottom padding = keyboard height, so the user can
                    // scroll the last fields above the keyboard.
                    padding: EdgeInsets.fromLTRB(
                      20,
                      20,
                      20,
                      20 + keyboardHeight,
                    ),
                    child: Column(
                      children: [
                        AppHeader(),
                        const SizedBox(height: 16),
                        FormCard(
                          title: 'Create Account',
                          subtitle:
                              'Enter your details to create your account.',
                          children: [
                            const FieldLabel('Full Name'),
                            const SizedBox(height: 8),
                            CustomTextField(
                              title: 'Enter full name',
                              controller: _controller.nameController,
                              errorText: _controller.errors['name'],
                              maxLength: Validators.nameMax,
                              prefixIcon: const Icon(Icons.person, size: 20),
                            ),
                            const SizedBox(height: 20),
                            const FieldLabel('Phone Number'),
                            const SizedBox(height: 8),
                            CustomTextField(
                              title: 'Enter phone number',
                              controller: _controller.phoneController,
                              errorText: _controller.errors['phone'],
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'[0-9+]'),
                                ),
                                PhoneInputFormatter(),
                              ],
                              prefixIcon: const Icon(Icons.phone, size: 20),
                            ),
                            const SizedBox(height: 20),
                            const FieldLabel('Password'),
                            const SizedBox(height: 8),
                            CustomTextField(
                              title: 'Enter password',
                              controller: _controller.passwordController,
                              errorText: _controller.errors['password'],
                              obscureText: _controller.obscurePassword,
                              prefixIcon: const Icon(Icons.lock, size: 20),
                              suffixIcon: IconButton(
                                onPressed: _controller.toggleObscurePassword,
                                icon: Icon(
                                  _controller.obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  size: 20,
                                ),
                              ),
                              maxLength: Validators.passwordMax,
                            ),
                            const SizedBox(height: 20),
                            const FieldLabel('Confirm Password'),
                            const SizedBox(height: 8),
                            CustomTextField(
                              title: 'Re-enter your password',
                              controller: _controller.confirmController,
                              errorText: _controller.errors['confirm'],
                              obscureText: _controller.obscureConfirm,
                              prefixIcon: const Icon(Icons.lock, size: 20),
                              suffixIcon: IconButton(
                                onPressed: _controller.toggleObscureConfirm,
                                icon: Icon(
                                  _controller.obscureConfirm
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  size: 20,
                                ),
                              ),
                              maxLength: Validators.passwordMax,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // ---------- Pinned bottom section (hidden by keyboard) ----------
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      PrimaryButton(
                        title: 'Create Account',
                        onPressed: _onSignUpPressed,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Already have an account?',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF52607C),
                            ),
                          ),
                          const SizedBox(width: 4),
                          GestureDetector(
                            onTap: () =>
                                Navigator.pushNamed(context, LoginScreen.id),
                            child: const Text(
                              'Log In',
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
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
