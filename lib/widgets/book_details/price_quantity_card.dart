import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/widgets/common/info_card.dart';
import 'package:material_ui/material_ui.dart';

class PriceQuantityCard extends StatelessWidget {
  const PriceQuantityCard({
    super.key,
    required this.price,
    required this.quantity,
  });

  final double price;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    final inStock = quantity > 0;
    final quantityText = inStock
        ? '$quantity ${quantity == 1 ? 'copy' : 'copies'}'
        : 'Out of stock';

    return InfoCard(
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Price',
                    style: TextStyle(fontSize: 13, color: kSecondaryColor),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: kPrimaryColor,
                    ),
                  ),
                ],
              ),
            ),
            Container(width: 1, color: Colors.black12),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Available Quantity',
                    style: TextStyle(fontSize: 13, color: kSecondaryColor),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: Text(
                      quantityText,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: inStock ? kPrimaryColor : Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}