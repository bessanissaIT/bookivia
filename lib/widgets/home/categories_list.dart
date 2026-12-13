import 'package:bookivia/constants/constant.dart';
import 'package:material_ui/material_ui.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({
    super.key,
    required this.categories,
    required this.onCategoryTap,
  });

  final List<String> categories;
  final void Function(String category) onCategoryTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isAll = category == 'All';

          return GestureDetector(
            // All معناها كل الكتب (الأقسام تحت)، فما بتفتح صفحة
            onTap: isAll ? null : () => onCategoryTap(category),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isAll ? kPrimaryColor : Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                category,
                style: TextStyle(color: isAll ? Colors.white : Colors.black),
              ),
            ),
          );
        },
      ),
    );
  }
}