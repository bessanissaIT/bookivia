import 'package:bookivia/constants/constant.dart';
import 'package:material_ui/material_ui.dart';

class BadgeIconButton extends StatelessWidget {
  const BadgeIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.count,
    this.showDot = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final int? count; // رقم البادج (السلة)
  final bool showDot; // نقطة (الإشعارات)

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: kContainerColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.black12, width: 1.5),
            ),
            child: Icon(icon, size: 22, color: kPrimaryColor),
          ),
          if (count != null && count! > 0)
            Positioned(
              top: -6,
              right: -6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFC4410C),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$count',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          if (showDot)
            Positioned(
              top: 6,
              right: 6,
              child: Container(
                width: 9,
                height: 9,
                decoration: const BoxDecoration(
                  color: Color(0xFFC4410C),
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}