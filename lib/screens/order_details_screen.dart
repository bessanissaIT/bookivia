import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/orders_controller.dart';
import 'package:bookivia/models/order.dart';
import 'package:bookivia/widgets/common/square_icon_button.dart';
import 'package:bookivia/widgets/orders/order_books_card.dart';
import 'package:bookivia/widgets/orders/order_header_card.dart';
import 'package:bookivia/widgets/orders/order_summary_card.dart';
import 'package:material_ui/material_ui.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});
  static String id = 'OrderDetailsScreen';

  @override
  Widget build(BuildContext context) {
    final initial = ModalRoute.of(context)!.settings.arguments as Order;
    final controller = OrdersController.instance;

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
                    'Order Details',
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
              // بنسمع للـ controller عشان الحالة تتحدث لو تغيّرت من Firestore
              child: ListenableBuilder(
                listenable: controller,
                builder: (context, _) {
                  final order = controller.orders.firstWhere(
                    (o) => o.id == initial.id,
                    orElse: () => initial,
                  );

                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    child: Column(
                      children: [
                        OrderHeaderCard(
                          order: order,
                          dateText: controller.formatDate(order.date),
                        ),
                        const SizedBox(height: 16),
                        OrderBooksCard(
                          items: order.items,
                          formatDate: controller.formatDate,
                        ),
                        const SizedBox(height: 16),
                        OrderSummaryCard(
                          address: '${order.street}, ${order.city}',
                          isPaid: order.isPaid,
                          total: order.total,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}