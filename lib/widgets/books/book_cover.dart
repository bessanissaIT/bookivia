import 'package:bookivia/constants/book_constants.dart';
import 'package:material_ui/material_ui.dart';

class BookCover extends StatelessWidget {
  const BookCover({
    super.key,
    this.coverUrl,
    this.borderRadius = 12,
    this.iconSize = 48,
  });

  final String? coverUrl;
  final double borderRadius;
  final double iconSize;

  Widget _placeholder() {
    return Container(
      color: kCoverColor,
      alignment: Alignment.center,
      child: Icon(Icons.menu_book, size: iconSize),
    );
  }

  @override
  Widget build(BuildContext context) {
    final url = coverUrl;

    Widget image;
    if (url == null || url.isEmpty) {
      image = _placeholder();
    } else if (url.startsWith('http')) {
      image = Image.network(
        url,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (_, __, ___) => _placeholder(),
      );
    } else {
      image = Image.asset(
        url,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (_, __, ___) => _placeholder(),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: image,
    );
  }
}