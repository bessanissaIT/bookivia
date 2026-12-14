import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/models/cart_item.dart';
import 'package:bookivia/widgets/common/info_card.dart';
import 'package:bookivia/widgets/review/review_book_row.dart';
import 'package:material_ui/material_ui.dart';

class ReviewBooksCard extends StatelessWidget {
  const ReviewBooksCard({
    super.key,
    required this.items,
    required this.formatDate,
  });

  final List<CartItem> items;
  final String Function(DateTime date) formatDate;

  // "Dec 14, 2026"
  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  String _shortDate(DateTime d) => '${_months[d.month - 1]} ${d.day}, ${d.year}';

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Books (${items.length})',
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: kPrimaryColor,
            ),
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < items.length; i++) ...[
            ReviewBookRow(
              item: items[i],
              dateText: _shortDate(items[i].returnDate),
            ),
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