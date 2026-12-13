import 'package:bookivia/models/book.dart';
import 'package:bookivia/widgets/search/search_result_tile.dart';
import 'package:material_ui/material_ui.dart';

class SearchResultsList extends StatelessWidget {
  const SearchResultsList({
    super.key,
    required this.hasQuery,
    required this.results,
    required this.onBookTap,
  });

  final bool hasQuery;
  final List<Book> results;
  final void Function(Book book) onBookTap;

  @override
  Widget build(BuildContext context) {
    if (!hasQuery) {
      return const Center(child: Text('Start typing to search'));
    }
    if (results.isEmpty) {
      return const Center(child: Text('No results'));
    }

    final count = results.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$count ${count == 1 ? 'book' : 'books'} found',
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.separated(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            itemCount: count,
            separatorBuilder: (context, index) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final book = results[index];
              return SearchResultTile(
                book: book,
                onTap: () => onBookTap(book),
              );
            },
          ),
        ),
      ],
    );
  }
}