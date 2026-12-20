import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/favorites_controller.dart';
import 'package:bookivia/screens/book_details_screen.dart';
import 'package:bookivia/widgets/favorites/favorite_tile.dart';
import 'package:material_ui/material_ui.dart';

class FavoritesTab extends StatelessWidget {
  const FavoritesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = FavoritesController.instance;

    return SafeArea(
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final items = controller.items;

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Favorites',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: kPrimaryColor,
                      ),
                    ),
                    Text(
                      '${items.length} saved',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: items.isEmpty
                      ? const Center(child: Text('No favorites yet'))
                      : ListView.separated(
                          itemCount: items.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 16),
                          itemBuilder: (context, index) {
                            final book = items[index];
                            return FavoriteTile(
                              book: book,
                              onTap: () => Navigator.pushNamed(
                                context,
                                BookDetailsScreen.id,
                                arguments: book,
                              ),
                              onRemove: () => controller.toggle(book),
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}