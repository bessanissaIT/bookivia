import 'package:bookivia/models/book.dart';

class CartItem {
  final Book book;
  final DateTime returnDate;

  const CartItem({required this.book, required this.returnDate});

  CartItem copyWith({DateTime? returnDate}) {
    return CartItem(book: book, returnDate: returnDate ?? this.returnDate);
  }

  Map<String, dynamic> toMap() => {
        'bookId': book.id,
        'book': book.toMap(),
        'returnDate': returnDate.millisecondsSinceEpoch,
      };

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      book: Book.fromMap(
        map['bookId'] as String,
        Map<String, dynamic>.from(map['book'] as Map),
      ),
      returnDate: DateTime.fromMillisecondsSinceEpoch(map['returnDate'] as int),
    );
  }
}