import 'package:bookivia/constants/constant.dart';
import 'package:material_ui/material_ui.dart';

// بتكتب "x left" أو "Out of stock" حسب الكمية
class StockLabel extends StatelessWidget {
  const StockLabel({
    super.key,
    required this.quantity,
    this.fontSize = 12,
    this.showCount = true,
  });

  final int quantity;
  final double fontSize;

  // true => "4 left" (الكرت)، false => "In stock" (صفحة التفاصيل)
  final bool showCount;

  @override
  Widget build(BuildContext context) {
    final inStock = quantity > 0;
    final text = !inStock
        ? 'Out of stock'
        : (showCount ? '$quantity left' : 'In stock');

    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        color: inStock ? kSecondaryColor : Colors.red,
      ),
    );
  }
}