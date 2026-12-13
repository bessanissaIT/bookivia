import 'package:bookivia/models/book.dart';
import 'package:material_ui/material_ui.dart';

class BookDetailsController extends ChangeNotifier {
  BookDetailsController({required this.book});

  final Book book;

  // أقصى مدة استعارة بالأيام
  static const int maxBorrowDays = 14;

  bool isFavorite = false;
  DateTime? returnDate;

  DateTime get firstDate {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  DateTime get lastDate => firstDate.add(const Duration(days: maxBorrowDays));

  void toggleFavorite() {
    // TODO: حفظ المفضلة عند الباك إند
    isFavorite = !isFavorite;
    notifyListeners();
  }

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