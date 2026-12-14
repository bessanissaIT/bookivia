import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/models/order.dart';
import 'package:bookivia/widgets/common/info_card.dart';
import 'package:bookivia/widgets/orders/status_badge.dart';
import 'package:material_ui/material_ui.dart';

class OrderHeaderCard extends StatelessWidget {
  const OrderHeaderCard({
    super.key,
    required this.order,
    required this.dateText,
  });

  final Order order;
  final String dateText;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Order #${order.displayId}',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Placed on $dateText',
                style: const TextStyle(fontSize: 14, color: kSecondaryColor),
              ),
            ],
          ),
          StatusBadge(status: order.status),
        ],
      ),
    );
  }
}