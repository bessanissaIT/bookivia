import 'package:bookivia/constants/sample_books.dart';
import 'package:bookivia/models/book.dart';
import 'package:bookivia/services/auth_service.dart';
import 'package:bookivia/services/book_service.dart';
import 'package:material_ui/material_ui.dart';

class HomeController extends ChangeNotifier {
  final _bookService = BookService();
  final _authService = AuthService();

  List<Book> books = [];
  bool isLoading = true;
  bool _disposed = false;

  Future<void> loadBooks() async {
    try {
      final result = await _bookService.getBooks();
      // TODO: احذفي الشرط لما الباك إند يضيف كتب
      books = result.isEmpty ? kSampleBooks : result;
    } catch (e) {
      // TODO: احذفي هالسطر لما الباك إند يجهز
      books = kSampleBooks;
    }
    isLoading = false;
    if (!_disposed) notifyListeners();
  }

  Future<void> logout() => _authService.logout();

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}