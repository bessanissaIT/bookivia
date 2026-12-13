import 'package:bookivia/models/book.dart';
import 'package:bookivia/widgets/books/book_cover.dart';
import 'package:bookivia/widgets/common/stock_label.dart';
import 'package:material_ui/material_ui.dart';

class BookCard extends StatelessWidget {
  const BookCard({super.key, required this.book, this.onTap});

  final Book book;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // الغلاف ياخد المساحة المتبقية، فكل الأغلفة بنفس الحجم
            Expanded(child: BookCover(coverUrl: book.coverUrl)),
            const SizedBox(height: 8),
            // ارتفاع ثابت يكفي سطرين، سواء العنوان سطر أو سطرين
            SizedBox(
              height: 36,
              child: Text(
                book.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  height: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              book.author,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '\$${book.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                StockLabel(quantity: book.quantity),
              ],
            ),
          ],
        ),
      ),
    );
  }
}