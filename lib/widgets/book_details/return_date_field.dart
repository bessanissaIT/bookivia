import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/widgets/common/info_card.dart';
import 'package:material_ui/material_ui.dart';

class ReturnDateField extends StatelessWidget {
  const ReturnDateField({
    super.key,
    required this.dateText,
    required this.maxDays,
    required this.onTap,
  });

  final String dateText;
  final int maxDays;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasDate = dateText.isNotEmpty;

    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select Return Date',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F3F8),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFB8C0D0), width: 1.5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    hasDate ? dateText : 'MM/DD/YYYY',
                    style: TextStyle(
                      fontSize: 16,
                      color: hasDate ? Colors.black : Colors.black45,
                    ),
                  ),
                  const Icon(Icons.calendar_month_outlined, size: 20),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Maximum borrowing duration is $maxDays days from receipt.',
            style: const TextStyle(fontSize: 12, color: kSecondaryColor),
          ),
        ],
      ),
    );
  }
}