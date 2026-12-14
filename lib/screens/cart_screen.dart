import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/cart_controller.dart';
import 'package:bookivia/screens/delivery_screen.dart';
import 'package:bookivia/widgets/cart/cart_item_card.dart';
import 'package:bookivia/widgets/common/square_icon_button.dart';
import 'package:bookivia/widgets/common/total_action_bar.dart';
import 'package:material_ui/material_ui.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});
  static String id = 'CartScreen';

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // نسخة مشتركة بكل التطبيق، فما منعمل لها dispose
  final _controller = CartController.instance;

  Future<void> _pickDate(int index) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _controller.items[index].returnDate,
      firstDate: _controller.firstDate,
      lastDate: _controller.lastDate,
    );
    if (picked != null) _controller.setReturnDate(index, picked);
  }

  void _onContinue() {
    Navigator.pushNamed(context, DeliveryScreen.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) {
            final items = _controller.items;

            return Column(
              children: [
                // ---------- الهيدر ----------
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
                        'Borrowing Cart',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: kPrimaryColor,
                        ),
                      ),
                    ],
                  ),
                ),

                // ---------- الكتب ----------
                Expanded(
                  child: items.isEmpty
                      ? const Center(child: Text('Your cart is empty'))
                      : ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: items.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 16),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return CartItemCard(
                              item: item,
                              dateText: _controller.formatDate(item.returnDate),
                              onDelete: () => _controller.removeItem(index),
                              onDateTap: () => _pickDate(index),
                            );
                          },
                        ),
                ),

                // ---------- المجموع + Continue ----------
                TotalActionBar(
                  label: 'Total Price',
                  total: _controller.totalPrice,
                  buttonTitle: 'Continue',
                  onPressed: items.isEmpty ? () {} : _onContinue,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}