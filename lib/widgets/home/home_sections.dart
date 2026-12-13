import 'package:bookivia/models/book.dart';
import 'package:bookivia/widgets/home/book_section.dart';
import 'package:material_ui/material_ui.dart';

class HomeSections extends StatelessWidget {
  const HomeSections({
    super.key,
    required this.books,
    required this.isLoading,
    required this.onBookTap,
    required this.onSeeAll,
  });

  final List<Book> books;
  final bool isLoading;
  final void Function(Book book) onBookTap;
  final void Function(String title) onSeeAll;

  // TODO: لما الباك إند يحدد (مميزة، جديدة، رائجة) منجيب كل قسم لحالو
  static const _titles = ['Featured Books', 'New Arrivals', 'Popular Books'];

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.only(top: 60),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (books.isEmpty) {
      return const Padding(
        padding: EdgeInsets.only(top: 60),
        child: Center(child: Text('No books yet')),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final title in _titles) ...[
          BookSection(
            title: title,
            books: books,
            onBookTap: onBookTap,
            onSeeAll: () => onSeeAll(title),
          ),
          if (title != _titles.last) const SizedBox(height: 24),
        ],
      ],
    );
  }
}