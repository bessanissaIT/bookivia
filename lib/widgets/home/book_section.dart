import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/models/book.dart';
import 'package:bookivia/widgets/books/book_card.dart';
import 'package:material_ui/material_ui.dart';

// قسم كتب: عنوان مع See All، وتحتو صف كتب بتنسحب أفقياً
class BookSection extends StatelessWidget {
  const BookSection({
    super.key,
    required this.title,
    required this.books,
    required this.onBookTap,
    this.onSeeAll,
  });

  final String title;
  final List<Book> books;
  final void Function(Book book) onBookTap;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kPrimaryColor,
              ),
            ),
            GestureDetector(
              onTap: onSeeAll,
              child: const Text(
                'See All',
                style: TextStyle(color: kPrimaryColor),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // القائمة الأفقية لازم يكون إلها ارتفاع محدد
       SizedBox(
  height: 250,
  child: ListView.separated(
    scrollDirection: Axis.horizontal,
    itemCount: books.length,
    separatorBuilder: (context, index) => const SizedBox(width: 12),
    itemBuilder: (context, index) {
      final book = books[index];

      return SizedBox(
        width: 150,
        child: BookCard(book: book, onTap: () => onBookTap(book)),
      );
    },
  ),
),
      ],
    );
  }
}
