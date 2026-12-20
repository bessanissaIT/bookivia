import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/models/book.dart';
import 'package:bookivia/widgets/books/book_cover.dart';
import 'package:bookivia/widgets/common/info_card.dart';
import 'package:material_ui/material_ui.dart';

class FavoriteTile extends StatelessWidget {
  const FavoriteTile({
    super.key,
    required this.book,
    required this.onTap,
    required this.onRemove,
  });

  final Book book;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final inStock = book.quantity > 0;

    return GestureDetector(
      onTap: onTap,
      child: InfoCard(
        child: Row(
          children: [
            SizedBox(
              width: 72,
              height: 110,
              child: BookCover(
                coverUrl: book.coverUrl,
                borderRadius: 8,
                iconSize: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: SizedBox(
                height: 110,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            book.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: onRemove,
                          child: const Padding(
                            padding: EdgeInsets.only(left: 8),
                            child: Icon(
                              Icons.favorite,
                              size: 22,
                              color: Color(0xFFC4410C),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      book.author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        color: kSecondaryColor,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          inStock ? '${book.quantity} available' : 'Out of stock',
                          style: TextStyle(
                            fontSize: 12,
                            color: inStock ? kSecondaryColor : Colors.red,
                          ),
                        ),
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
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}