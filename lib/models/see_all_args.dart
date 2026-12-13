import 'package:bookivia/models/book.dart';

// البيانات اللي منبعتها لصفحة See All
class SeeAllArgs {
  final String title;
  final List<Book> books;

  const SeeAllArgs({required this.title, required this.books});
}
