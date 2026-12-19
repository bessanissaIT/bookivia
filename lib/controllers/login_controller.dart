import 'package:bookivia/core/auth_error_handler.dart';
import 'package:bookivia/core/validators.dart';
import 'package:bookivia/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class LoginController extends ChangeNotifier {
  final _authService = AuthService();

  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  

  bool obscurePassword = true;
  bool isLoading = false;

  void toggleObscure() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  /// يرجع null إذا نجح، أو نص الخطأ إذا فشل
  Map<String, String> errors = {};

  Future<String?> login() async {
    final phone = phoneController.text.trim();
    final password = passwordController.text.trim();

    errors = Validators.login(phone: phone, password: password);
    notifyListeners(); // عشان الحقول تتلون

    if (errors.isNotEmpty) return 'Please fix the highlighted fields';

    isLoading = true;
    notifyListeners();
    try {
      await _authService.login(phone: phone, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return AuthErrorHandler.message(e.code);
    } catch (e) {
      return 'Error: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
