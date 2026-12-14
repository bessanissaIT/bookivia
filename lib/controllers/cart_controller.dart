import 'package:bookivia/models/book.dart';
import 'package:bookivia/models/cart_item.dart';
import 'package:bookivia/services/cart_service.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class CartController extends ChangeNotifier {
  CartController._();
  static final CartController instance = CartController._();

  static const int maxBorrowDays = 14;

  final _service = CartService();
  final List<CartItem> items = [];

  int get count => items.length;

  DateTime get firstDate {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  DateTime get lastDate => firstDate.add(const Duration(days: maxBorrowDays));

  double get totalPrice =>
      items.fold(0.0, (sum, item) => sum + item.book.price);

  bool contains(Book book) => items.any((i) => i.book.id == book.id);

  // بتنادى مرة عند فتح التطبيق بعد تسجيل الدخول
  Future<void> load() async {
    try {
      final saved = await _service.load();
      items
        ..clear()
        ..addAll(saved);
      notifyListeners();
    } catch (e) {
      debugPrint('Cart load error: $e');
    }
  }

  Future<void> _save() async {
    try {
      await _service.save(items);
    } catch (e) {
      debugPrint('Cart save error: $e');
    }
  }

  /// يرجع null إذا انضاف، أو نص الخطأ
  String? addItem(Book book, DateTime returnDate) {
    if (contains(book)) return 'This book is already in your cart';
    items.add(CartItem(book: book, returnDate: returnDate));
    notifyListeners();
    _save();
    return null;
  }

  void removeItem(int index) {
    items.removeAt(index);
    notifyListeners();
    _save();
  }

  void setReturnDate(int index, DateTime date) {
    items[index] = items[index].copyWith(returnDate: date);
    notifyListeners();
    _save();
  }

  // بعد تأكيد الطلب: بيفرّغ السلة وبيحفظها فاضية
  Future<void> clear() async {
    items.clear();
    notifyListeners();
    await _save();
  }

  // عند تسجيل الخروج: بيفرّغ الذاكرة بس، والمخزّن بيضل
  void reset() {
    items.clear();
    notifyListeners();
  }

  String formatDate(DateTime d) {
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '$m/$day/${d.year}';
  }
}