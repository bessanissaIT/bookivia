import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/models/book.dart';
import 'package:bookivia/models/see_all_args.dart';
import 'package:bookivia/screens/book_details_screen.dart';
import 'package:bookivia/widgets/books/books_grid.dart';
import 'package:material_ui/material_ui.dart';

class SeeAllScreen extends StatelessWidget {
  const SeeAllScreen({super.key});
  static String id = 'SeeAllScreen';

  void _openBookDetails(BuildContext context, Book book) {
    Navigator.pushNamed(context, BookDetailsScreen.id, arguments: book);
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as SeeAllArgs;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        title: Text(args.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: args.books.isEmpty
            ? const Center(child: Text('No books yet'))
            : BooksGrid(
                books: args.books,
                onBookTap: (book) => _openBookDetails(context, book),
              ),
      ),
    );
  }
}
