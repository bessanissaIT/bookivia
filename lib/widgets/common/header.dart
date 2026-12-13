import 'package:bookivia/constants/constant.dart';
import 'package:material_ui/material_ui.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: kContainerColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black12,width: 2),
              ),
              child: Icon(Icons.arrow_back),
            ),
          ),
        ),
        Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(kLogo,height: 36,),
          SizedBox(width: 8,),
         Text('Bookivia',
                    style: TextStyle(
                      color: kPrimaryColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),)
        ],
        )
      ],
    );
  }
}