import 'package:bookivia/models/book.dart';
import 'package:material_ui/material_ui.dart';

class BookSearchController extends ChangeNotifier {
  BookSearchController({required this.books});

  // كل الكتب اللي منبحث فيها (جايين من الـ Home)
  final List<Book> books;

  final textController = TextEditingController();

  String _query = '';

  // هل المستخدم كتب شي؟
  bool get hasQuery => _query.isNotEmpty;

  // نتائج البحث بالاسم أو بالتصنيف
  List<Book> get results {
    if (!hasQuery) return [];

    return books.where((book) {
      final title = book.title.toLowerCase();
      final category = book.category.toLowerCase();
      return title.contains(_query) || category.contains(_query);
    }).toList();
  }

  // بتنادى كل ما المستخدم يكتب حرف
  void onQueryChanged(String text) {
    _query = text.trim().toLowerCase();
    notifyListeners();
  }

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }
}
