import 'package:bookivia/models/book.dart';
import 'package:bookivia/widgets/books/book_card.dart';
import 'package:material_ui/material_ui.dart';

// شبكة كتب (عمودين)، بنستخدمها بالـ Home وSearch وCategory
class BooksGrid extends StatelessWidget {
  const BooksGrid({super.key, required this.books, this.onBookTap});

  final List<Book> books;
  final void Function(Book book)? onBookTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: books.length,
      itemBuilder: (context, index) {
        final book = books[index];

        return BookCard(
          book: book,
          onTap: () {
            if (onBookTap != null) {
              onBookTap!(book);
            }
          },
        );
      },
    );
  }
}
