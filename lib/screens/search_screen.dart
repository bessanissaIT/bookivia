import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/book_search_controller.dart';
import 'package:bookivia/models/book.dart';
import 'package:bookivia/screens/book_details_screen.dart';
import 'package:bookivia/widgets/search/search_field.dart';
import 'package:bookivia/widgets/search/search_results_list.dart';
import 'package:bookivia/widgets/common/square_icon_button.dart';
import 'package:material_ui/material_ui.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  static String id = 'SearchScreen';

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  BookSearchController? _controller;

  // الـ arguments ما بتتوفر بـ initState، فبنقراها هون
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return; // مرة وحدة بس

    final books = ModalRoute.of(context)!.settings.arguments as List<Book>;
    _controller = BookSearchController(books: books);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _openBookDetails(Book book) {
    Navigator.pushNamed(context, BookDetailsScreen.id, arguments: book);
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller!;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------- الهيدر ----------
              Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SquareIconButton(
                      icon: Icons.arrow_back,
                      onTap: () => Navigator.pop(context),
                    ),
                  ),
                  const Text(
                    'Search Results',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: kPrimaryColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ---------- حقل البحث ----------
              AppSearchField(
                controller: controller.textController,
                onChanged: controller.onQueryChanged,
                autofocus: true,
                hint: 'Search by name or category',
              ),
              const SizedBox(height: 20),

              // ---------- النتائج ----------
              Expanded(
                child: ListenableBuilder(
                  listenable: controller,
                  builder: (context, _) => SearchResultsList(
                    hasQuery: controller.hasQuery,
                    results: controller.results,
                    onBookTap: _openBookDetails,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}