import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/models/order.dart';
import 'package:bookivia/widgets/books/book_cover.dart';
import 'package:bookivia/widgets/common/info_card.dart';
import 'package:material_ui/material_ui.dart';

class OrderBooksCard extends StatelessWidget {
  const OrderBooksCard({
    super.key,
    required this.items,
    required this.formatDate,
  });

  final List<OrderItem> items;
  final String Function(DateTime date) formatDate;

  Widget _row(OrderItem item) {
    return Row(
      children: [
        SizedBox(
          width: 48,
          height: 64,
          child: BookCover(
            coverUrl: item.coverUrl,
            borderRadius: 6,
            iconSize: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Return by ${formatDate(item.returnDate)}',
                style: const TextStyle(fontSize: 12, color: kSecondaryColor),
              ),
            ],
          ),
        ),
        Text(
          '\$${item.price.toStringAsFixed(2)}',
          style: const TextStyle(fontSize: 15, color: kPrimaryColor),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Borrowed Books',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: kPrimaryColor,
            ),
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < items.length; i++) ...[
            _row(items[i]),
            if (i != items.length - 1) ...[
              const SizedBox(height: 12),
              const Divider(height: 1, color: Colors.black12),
              const SizedBox(height: 12),
            ],
          ],
        ],
      ),
    );
  }
}