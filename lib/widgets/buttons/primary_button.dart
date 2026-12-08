import 'package:bookivia/constants/constant.dart';
import 'package:material_ui/material_ui.dart';

class PrimaryButton extends StatelessWidget {
   PrimaryButton({super.key,required this.title,this.onPressed});
String title;
VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
    child: Container(
      height: 56,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: kPrimaryButtonColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(title,style: TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),),
    ),
    );
  }
}