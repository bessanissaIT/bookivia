import 'package:bookivia/models/book.dart';

// البيانات اللي منبعتها لصفحة كتب التصنيف
class CategoryBooksArgs {
  final String category;
  final List<Book> books;

  const CategoryBooksArgs({required this.category, required this.books});
}
