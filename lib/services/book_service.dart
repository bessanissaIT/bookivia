import 'package:bookivia/models/book.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BookService {
  final _db = FirebaseFirestore.instance;

  // بتجيب كل الكتب من collection اسمو books
  Future<List<Book>> getBooks() async {
    final snapshot = await _db.collection('books').get();

    final books = <Book>[];
    for (final doc in snapshot.docs) {
      books.add(Book.fromMap(doc.id, doc.data()));
    }
    return books;
  }
}
