import 'package:bookivia/controllers/cart_controller.dart';
import 'package:bookivia/models/delivery_info.dart';
import 'package:material_ui/material_ui.dart';

class DeliveryController extends ChangeNotifier {
  final streetController = TextEditingController();
  final cityController = TextEditingController();
  final noteController = TextEditingController();

  PaymentMethod paymentMethod = PaymentMethod.cashOnDelivery;
  Map<String, String> errors = {};

  double get total => CartController.instance.totalPrice;

  void selectPayment(PaymentMethod method) {
    paymentMethod = method;
    notifyListeners();
  }

  /// يرجع البيانات إذا صحيحة، أو null إذا في أخطاء
  DeliveryInfo? validate() {
    final street = streetController.text.trim();
    final city = cityController.text.trim();
    final note = noteController.text.trim();

    errors = {};
    if (street.isEmpty) errors['street'] = 'Street address is required';
    if (city.isEmpty) errors['city'] = 'City is required';
    notifyListeners();

    if (errors.isNotEmpty) return null;

    return DeliveryInfo(
      street: street,
      city: city,
      note: note,
      paymentMethod: paymentMethod,
    );
  }

  @override
  void dispose() {
    streetController.dispose();
    cityController.dispose();
    noteController.dispose();
    super.dispose();
  }
}