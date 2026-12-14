import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/widgets/common/info_card.dart';
import 'package:material_ui/material_ui.dart';

class ReviewPaymentCard extends StatelessWidget {
  const ReviewPaymentCard({super.key, required this.methodName});

  final String methodName;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      child: Row(
        children: [
          const Icon(Icons.payments_outlined, size: 22, color: kPrimaryColor),
          const SizedBox(width: 8),
          const Text(
            'Payment Method',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: kPrimaryColor,
            ),
          ),
          const Spacer(),
          Text(methodName, style: const TextStyle(fontSize: 15)),
        ],
      ),
    );
  }
}