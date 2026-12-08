import 'dart:async';

import 'package:bookivia/services/otp_service.dart';
import 'package:material_ui/material_ui.dart';

class OtpController extends ChangeNotifier {
  OtpController({required this.phone});

  final String phone;
  final _otpService = OtpService();

  static const int otpLength = 6;
  static const int resendSeconds = 30;

  final List<TextEditingController> boxControllers =
      List.generate(otpLength, (_) => TextEditingController());
  final List<FocusNode> focusNodes =
      List.generate(otpLength, (_) => FocusNode());

  Timer? _timer;
  int secondsLeft = resendSeconds;
  bool isLoading = false;
  String? errorText;

  bool get canResend => secondsLeft == 0;

  String get timerText {
    final m = (secondsLeft ~/ 60).toString().padLeft(2, '0');
    final s = (secondsLeft % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  String get code => boxControllers.map((c) => c.text).join();

  // ---------- العداد ----------
  void startTimer() {
    _timer?.cancel();
    secondsLeft = resendSeconds;
    notifyListeners();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsLeft == 0) {
        timer.cancel();
      } else {
        secondsLeft--;
        notifyListeners();
      }
    });
  }

  // ---------- التنقل بين الخانات ----------
  void onBoxChanged(String value, int index) {
    if (errorText != null) {
      errorText = null;
      notifyListeners();
    }
    if (value.isNotEmpty && index < otpLength - 1) {
      focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
  }

  void _clearBoxes() {
    for (final c in boxControllers) {
      c.clear();
    }
    focusNodes.first.requestFocus();
  }

  // ---------- إرسال الكود ----------
  /// يرجع null إذا نجح، أو نص الخطأ
  Future<String?> sendCode() async {
    try {
      await _otpService.sendOtp(phone);
      startTimer();
      return null;
    } catch (e) {
      return 'Could not send the code, please try again';
    }
  }

  Future<String?> resend() async {
    if (!canResend) return null;
    _clearBoxes();
    return sendCode();
  }

  // ---------- التحقق ----------
  /// يرجع true إذا الكود صح
  Future<bool> verify() async {
    if (code.length < otpLength) {
      errorText = 'Please enter the 6-digit code';
      notifyListeners();
      return false;
    }

    isLoading = true;
    errorText = null;
    notifyListeners();
    try {
      final ok = await _otpService.verifyOtp(phone, code);
      if (!ok) {
        errorText = 'Incorrect code, please try again';
        _clearBoxes();
      }
      return ok;
    } catch (e) {
      errorText = 'Something went wrong, please try again';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in boxControllers) {
      c.dispose();
    }
    for (final f in focusNodes) {
      f.dispose();
    }
    super.dispose();
  }
}