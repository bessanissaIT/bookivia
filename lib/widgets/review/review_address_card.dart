import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/widgets/common/info_card.dart';
import 'package:material_ui/material_ui.dart';

class ReviewAddressCard extends StatelessWidget {
  const ReviewAddressCard({
    super.key,
    required this.street,
    required this.city,
    required this.note,
  });

  final String street;
  final String city;
  final String note;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.location_on_outlined, size: 22, color: kPrimaryColor),
              SizedBox(width: 8),
              Text(
                'Delivery Address',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text('$street, $city', style: const TextStyle(fontSize: 15)),
          if (note.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              'Note: $note',
              style: const TextStyle(fontSize: 13, color: kSecondaryColor),
            ),
          ],
        ],
      ),
    );
  }
}