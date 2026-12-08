class OtpService {
  /// لاحقاً: Firebase Phone Auth أو POST /auth/send-otp
  Future<void> sendOtp(String phone) async {
    await Future.delayed(const Duration(seconds: 1));
  }

  /// لاحقاً: التحقق يصير عالسيرفر
  Future<bool> verifyOtp(String phone, String code) async {
    await Future.delayed(const Duration(seconds: 1));
    return code == '123456'; // كود تجريبي ثابت
  }
}