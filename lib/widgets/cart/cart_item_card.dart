import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/models/cart_item.dart';
import 'package:bookivia/widgets/books/book_cover.dart';
import 'package:bookivia/widgets/cart/cart_date_field.dart';
import 'package:bookivia/widgets/common/info_card.dart';
import 'package:material_ui/material_ui.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({
    super.key,
    required this.item,
    required this.dateText,
    required this.onDelete,
    required this.onDateTap,
  });

  final CartItem item;
  final String dateText;
  final VoidCallback onDelete;
  final VoidCallback onDateTap;

  @override
  Widget build(BuildContext context) {
    final book = item.book;

    return InfoCard(
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 65,
                height: 98,
                child: BookCover(
                  coverUrl: book.coverUrl,
                  borderRadius: 8,
                  iconSize: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '\$${book.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: kPrimaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: onDelete,
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Icon(
                    Icons.delete_outline,
                    size: 22,
                    color: Color(0xFFB3261E),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: Colors.black12),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Return Date',
                style: TextStyle(fontSize: 13, color: kSecondaryColor),
              ),
              CartDateField(dateText: dateText, onTap: onDateTap),
            ],
          ),
        ],
      ),
    );
  }
}