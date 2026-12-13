import 'package:bookivia/widgets/common/badge_icon_button.dart';
import 'package:material_ui/material_ui.dart';

class BookDetailsHeader extends StatelessWidget {
  const BookDetailsHeader({
    super.key,
    required this.isFavorite,
    required this.onBack,
    required this.onFavoriteTap,
  });

  final bool isFavorite;
  final VoidCallback onBack;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          BadgeIconButton(icon: Icons.arrow_back, onTap: onBack),
          BadgeIconButton(
            icon: isFavorite ? Icons.favorite : Icons.favorite_border,
            onTap: onFavoriteTap,
          ),
        ],
      ),
    );
  }
}