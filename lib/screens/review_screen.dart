import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/cart_controller.dart';
import 'package:bookivia/controllers/orders_controller.dart';
import 'package:bookivia/core/app_snackbar.dart';
import 'package:bookivia/models/delivery_info.dart';
import 'package:bookivia/models/order.dart';
import 'package:bookivia/screens/main_shell.dart';
import 'package:bookivia/services/order_service.dart';
import 'package:bookivia/widgets/common/square_icon_button.dart';
import 'package:bookivia/widgets/common/total_action_bar.dart';
import 'package:bookivia/widgets/review/review_address_card.dart';
import 'package:bookivia/widgets/review/review_books_card.dart';
import 'package:bookivia/widgets/review/review_payment_card.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});
  static String id = 'ReviewScreen';

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final _cart = CartController.instance;
  bool _saving = false;

  String _paymentName(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.cashOnDelivery:
        return 'Cash on Delivery';
      case PaymentMethod.libraryWallet:
        return 'Library Wallet';
    }
  }

  Future<void> _onConfirm(DeliveryInfo info) async {
    if (_saving || _cart.items.isEmpty) return;

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      showAppMessage(context, 'Please log in again');
      return;
    }

    setState(() => _saving = true);
    try {
      final order = Order(
        id: '',
        userId: uid,
        date: DateTime.now(),
        total: _cart.totalPrice,
        status: OrderStatus.preparing, // قيد التحضير
        items: _cart.items.map(OrderItem.fromCartItem).toList(),
        street: info.street,
        city: info.city,
        note: info.note,
        paymentMethod: info.paymentMethod,
      );

      final saved = await OrderService().createOrder(order);
 
      await _cart.clear();

      if (!mounted) return;
      showAppMessage(context, 'Order placed successfully');
      Navigator.pushNamedAndRemoveUntil(
        context,
        MainShell.id,
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      showAppMessage(context, 'Could not place the order, please try again');
      setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final info = ModalRoute.of(context)!.settings.arguments as DeliveryInfo;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SquareIconButton(
                      icon: Icons.arrow_back,
                      onTap: () => Navigator.pop(context),
                    ),
                  ),
                  const Text(
                    'Review Order',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: kPrimaryColor,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: Column(
                  children: [
                    ReviewBooksCard(
                      items: _cart.items,
                      formatDate: _cart.formatDate,
                    ),
                    const SizedBox(height: 16),
                    ReviewAddressCard(
                      street: info.street,
                      city: info.city,
                      note: info.note,
                    ),
                    const SizedBox(height: 16),
                    ReviewPaymentCard(
                      methodName: _paymentName(info.paymentMethod),
                    ),
                  ],
                ),
              ),
            ),
            TotalActionBar(
              label: 'Total Amount',
              total: _cart.totalPrice,
              buttonTitle: _saving ? 'Please wait...' : 'Confirm Order & Pay',
              onPressed: () => _onConfirm(info),
            ),
          ],
        ),
      ),
    );
  }
}