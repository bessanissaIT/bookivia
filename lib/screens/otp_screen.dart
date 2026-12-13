import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/otp_controller.dart';
import 'package:bookivia/controllers/sign_up_controller.dart';
import 'package:bookivia/core/app_snackbar.dart';
import 'package:bookivia/models/sign_up_data.dart';
import 'package:bookivia/screens/login_screen.dart';
import 'package:bookivia/widgets/buttons/primary_button.dart';
import 'package:bookivia/widgets/forms/field_label.dart';
import 'package:bookivia/widgets/forms/form_card.dart';
import 'package:bookivia/widgets/common/header.dart';
import 'package:bookivia/widgets/forms/otp_box.dart';
import 'package:bookivia/widgets/forms/resend_row.dart';
import 'package:material_ui/material_ui.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});
  static String id = 'OtpScreen';

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  OtpController? _controller;
  late SignUpData _data;
  final _signUpController = SignUpController();

  // نقرأ الـ arguments هون لأنها ما بتتوفر بـ initState
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return; // مرة وحدة بس

    _data = ModalRoute.of(context)!.settings.arguments as SignUpData;
    _controller = OtpController(phone: _data.phone);
    _sendFirstCode();
  }

  Future<void> _sendFirstCode() async {
    final error = await _controller!.sendCode();
    if (!mounted) return;
    if (error != null) showAppMessage(context, error);
  }

  @override
  void dispose() {
    _controller?.dispose();
    _signUpController.dispose();
    super.dispose();
  }

  Future<void> _onResend() async {
    final error = await _controller!.resend();
    if (!mounted) return;
    if (error != null) {
      showAppMessage(context, error);
    } else {
      showAppMessage(context, 'Code sent again');
    }
  }

  Future<void> _onVerify() async {
    final ok = await _controller!.verify();
    if (!mounted || !ok) return; // الخطأ بيظهر تحت الخانات

    // الكود صح، ننشئ الحساب
    final error = await _signUpController.createAccount(_data);
    if (!mounted) return;

    if (error != null) {
      showAppMessage(context, error);
      return;
    }
    showAppMessage(context, 'Account created successfully');
    Navigator.pushNamedAndRemoveUntil(
      context,
      LoginScreen.id,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller!;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: ListenableBuilder(
            listenable: Listenable.merge([controller, _signUpController]),
            builder: (context, _) {
              final busy = controller.isLoading || _signUpController.isLoading;

              return Column(
                children: [
                  AppHeader(),
                  const SizedBox(height: 16),
                  FormCard(
                    title: 'Verify your phone number',
                    subtitle:
                        'Enter the 6-digit code sent to your phone number.',
                    children: [
                      const FieldLabel('Verification Code'),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(
                          OtpController.otpLength,
                          (i) => OtpBox(
                            controller: controller.boxControllers[i],
                            focusNode: controller.focusNodes[i],
                            onChanged: (v) => controller.onBoxChanged(v, i),
                          ),
                        ),
                      ),
                      if (controller.errorText != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          controller.errorText!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.red,
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      ResendRow(
                        timerText: controller.timerText,
                        canResend: controller.canResend,
                        onResend: _onResend,
                      ),
                      const SizedBox(height: 20),
                      PrimaryButton(
                        title: busy ? 'Please wait...' : 'Verify',
                        onPressed: busy ? () {} : _onVerify,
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