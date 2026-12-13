import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/widgets/buttons/primary_button.dart';
import 'package:material_ui/material_ui.dart';

class BottomActionBar extends StatelessWidget {
  const BottomActionBar({
    super.key,
    required this.title,
    required this.onPressed,
  });

  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      color: kContainerColor,
      child: PrimaryButton(title: title, onPressed: onPressed),
    );
  }
}