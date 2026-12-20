import 'package:bookivia/models/book.dart';
import 'package:material_ui/material_ui.dart';
import 'package:bookivia/controllers/favorites_controller.dart';

class BookDetailsController extends ChangeNotifier {
BookDetailsController({required this.book}) {
  FavoritesController.instance.addListener(notifyListeners);
}

@override
void dispose() {
  FavoritesController.instance.removeListener(notifyListeners);
  super.dispose();
}
  final Book book;

  // أقصى مدة استعارة بالأيام
  static const int maxBorrowDays = 14;

  bool get isFavorite => FavoritesController.instance.isFavorite(book);

  DateTime? returnDate;

  DateTime get firstDate {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  DateTime get lastDate => firstDate.add(const Duration(days: maxBorrowDays));

void toggleFavorite() => FavoritesController.instance.toggle(book);
  void setReturnDate(DateTime date) {
    returnDate = date;
    notifyListeners();
  }

  // بيطلع التاريخ بصيغة MM/DD/YYYY
  String get returnDateText {
    final d = returnDate;
    if (d == null) return '';
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '$m/$day/${d.year}';
  }

  /// يرجع null إذا كل شي تمام، أو نص الخطأ
  String? validate() {
    if (book.quantity <= 0) return 'This book is out of stock';
    if (returnDate == null) return 'Please select a return date';
    return null;
  }
}