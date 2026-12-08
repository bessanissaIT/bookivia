import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/widgets/header.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
static String id = 'home_screen';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: kBackgroundColor,
       title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset( kLogo, width: 40, height: 40),
            SizedBox(width: 8),
           Text(
              'Bookivia',
              style: TextStyle(
                color: Color(0xFF1F3A6E),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
           
          
          ],
      ),),
      backgroundColor: kBackgroundColor,
     
    );
  }
}