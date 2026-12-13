import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/models/book.dart';
import 'package:bookivia/models/category_books_args.dart';
import 'package:bookivia/screens/book_details_screen.dart';
import 'package:bookivia/widgets/books/books_grid.dart';
import 'package:material_ui/material_ui.dart';

class CategoryBooksScreen extends StatelessWidget {
  const CategoryBooksScreen({super.key});
  static String id = 'CategoryBooksScreen';

  void _openBookDetails(BuildContext context, Book book) {
    Navigator.pushNamed(context, BookDetailsScreen.id, arguments: book);
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as CategoryBooksArgs;

    // منخلي بس كتب هاد التصنيف
    final categoryBooks = args.books
        .where((book) => book.category == args.category)
        .toList();

    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        title: Text(args.category),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: categoryBooks.isEmpty
            ? const Center(child: Text('No books in this category'))
            : BooksGrid(
                books: categoryBooks,
                onBookTap: (book) => _openBookDetails(context, book),
              ),
      ),
    );
  }
}
