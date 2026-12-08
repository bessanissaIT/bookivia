import 'package:bookivia/constants/constant.dart';
import 'package:material_ui/material_ui.dart';

class SecandoryButton extends StatelessWidget {
   SecandoryButton({super.key,required this.title,this.onPressed});
VoidCallback? onPressed;
String title;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 65,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: kSecondaryButtonColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.black12,width: 2),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: kPrimaryColor,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}