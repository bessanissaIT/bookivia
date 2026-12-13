import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/widgets/common/info_card.dart';
import 'package:material_ui/material_ui.dart';

class DescriptionCard extends StatelessWidget {
  const DescriptionCard({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Description',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: kPrimaryColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
              color: kSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }
}