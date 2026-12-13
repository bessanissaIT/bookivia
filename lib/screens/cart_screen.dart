import 'package:bookivia/constants/constant.dart';
import 'package:material_ui/material_ui.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  static String id = 'CartScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        title: const Text('Cart'),
      ),
      body: const Center(child: Text('Your cart is empty')),
    );
  }
}