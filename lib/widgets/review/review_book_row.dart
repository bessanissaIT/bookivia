import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/models/cart_item.dart';
import 'package:bookivia/widgets/books/book_cover.dart';
import 'package:material_ui/material_ui.dart';

class ReviewBookRow extends StatelessWidget {
  const ReviewBookRow({super.key, required this.item, required this.dateText});

  final CartItem item;
  final String dateText;

  @override
  Widget build(BuildContext context) {
    final book = item.book;

    return Row(
      children: [
        SizedBox(
          width: 48,
          height: 64,
          child: BookCover(
            coverUrl: book.coverUrl,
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
                book.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Return by $dateText',
                style: const TextStyle(fontSize: 12, color: kSecondaryColor),
              ),
            ],
          ),
        ),
        Text(
          '\$${book.price.toStringAsFixed(2)}',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: kPrimaryColor,
          ),
        ),
      ],
    );
  }
}