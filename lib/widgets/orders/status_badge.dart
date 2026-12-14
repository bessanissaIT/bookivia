import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/models/order.dart';
import 'package:material_ui/material_ui.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final OrderStatus status;

  String get _text {
    switch (status) {
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.received:
        return 'Received';
    }
  }

  Color get _color {
    switch (status) {
      case OrderStatus.preparing:
        return kPrimaryColor;
      case OrderStatus.shipped:
        return const Color(0xFFC4410C);
      case OrderStatus.received:
        return const Color(0xFF2E7D32);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: _color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        _text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}