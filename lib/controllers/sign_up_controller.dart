import 'package:bookivia/core/auth_error_handler.dart';
import 'package:bookivia/core/validators.dart';
import 'package:bookivia/models/sign_up_data.dart';
import 'package:bookivia/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class SignUpController extends ChangeNotifier {
  final _authService = AuthService();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirm = true;
  bool isLoading = false;

  void toggleObscurePassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  void toggleObscureConfirm() {
    obscureConfirm = !obscureConfirm;
    notifyListeners();
  }

  Map<String, String> errors = {};

/// يرجع البيانات إذا المدخلات صحيحة، أو null إذا في أخطاء
SignUpData? validate() {
  final name = nameController.text.trim();
  final phone = phoneController.text.trim();
  final password = passwordController.text;
  final confirm = confirmController.text;

  errors = Validators.signUp(
    name: name,
    phone: phone,
    password: password,
    confirm: confirm,
  );
  notifyListeners();

  if (errors.isNotEmpty) return null;

  return SignUpData(name: name, phone: phone, password: password);
}

/// ينشئ الحساب فعلياً (بعد نجاح الـ OTP)
Future<String?> createAccount(SignUpData data) async {
  isLoading = true;
  notifyListeners();
  try {
    await _authService.signup(
      phone: data.phone,
      password: data.password,
      name: data.name,
    );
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
    nameController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }
}