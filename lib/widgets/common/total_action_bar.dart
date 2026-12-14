import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/widgets/buttons/primary_button.dart';
import 'package:material_ui/material_ui.dart';

class TotalActionBar extends StatelessWidget {
  const TotalActionBar({
    super.key,
    required this.label,
    required this.total,
    required this.buttonTitle,
    required this.onPressed,
  });

  final String label;
  final double total;
  final String buttonTitle;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      color: kContainerColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 16, color: kSecondaryColor),
              ),
              Text(
                '\$${total.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          PrimaryButton(title: buttonTitle, onPressed: onPressed),
        ],
      ),
    );
  }
}