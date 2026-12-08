import 'package:bookivia/constants/constant.dart';
import 'package:material_ui/material_ui.dart';

class FormCard extends StatelessWidget {
  const FormCard({super.key,required this.title,required this.subtitle, required this.children});
  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kContainerColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12,width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,style: TextStyle(fontSize: 28,
          fontWeight:FontWeight.bold,
          color: kPrimaryColor,
          ),
          ),
          const SizedBox(height: 6,),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 16,
              color: kSecondaryColor,
            ),
          ),
          const SizedBox(height: 24,),
...children,
        ],
      ),
    );
  }
}