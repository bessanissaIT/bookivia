import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/orders_controller.dart';
import 'package:bookivia/screens/order_details_screen.dart';
import 'package:bookivia/widgets/orders/order_card.dart';
import 'package:bookivia/widgets/orders/orders_tab_switch.dart';
import 'package:material_ui/material_ui.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  // نسخة مشتركة، فما منعمل لها dispose
  final _controller = OrdersController.instance;



  Widget _buildList(List orders) {
    if (_controller.isLoading && _controller.orders.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (orders.isEmpty) {
      return const Center(child: Text('No orders yet'));
    }
   return ListView.separated(
  itemCount: orders.length,
  separatorBuilder: (context, index) => const SizedBox(height: 16),
  itemBuilder: (context, index) {
    final order = orders[index];
   return OrderCard(
  order: order,
  dateText: _controller.formatDate(order.date),
  onTap: () => Navigator.pushNamed(
    context,
    OrderDetailsScreen.id,
    arguments: order,
  ),
);
  },
);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  'My Orders',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: kPrimaryColor,
                  ),
                ),
                const SizedBox(height: 20),
                OrdersTabSwitch(
                  showArchive: _controller.showArchive,
                  onChanged: _controller.selectTab,
                ),
                const SizedBox(height: 20),
                Expanded(child: _buildList(_controller.visibleOrders)),
              ],
            ),
          );
        },
      ),
    );
  }
}