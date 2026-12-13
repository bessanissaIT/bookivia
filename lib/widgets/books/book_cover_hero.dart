import 'package:bookivia/widgets/books/book_cover.dart';
import 'package:material_ui/material_ui.dart';

class BookCoverHero extends StatelessWidget {
  const BookCoverHero({super.key, required this.coverUrl});

  final String coverUrl;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 260,
        width: 175,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 16,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: BookCover(coverUrl: coverUrl, borderRadius: 12, iconSize: 80),
      ),
    );
  }
}