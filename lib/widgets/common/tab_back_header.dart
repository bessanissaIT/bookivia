import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/tab_controller.dart';
import 'package:bookivia/widgets/common/square_icon_button.dart';
import 'package:material_ui/material_ui.dart';

class TabBackHeader extends StatelessWidget {
  const TabBackHeader({
    super.key,
    required this.title,
    this.trailing,
    this.fontSize = 20,
  });

  final String title;
  final Widget? trailing; // مثل "3 saved"
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppTabs.fromProfile,
      builder: (context, fromProfile, _) {
        return SizedBox(
          height: 44,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (fromProfile)
                Align(
                  alignment: Alignment.centerLeft,
                  child: SquareIconButton(
                    icon: Icons.arrow_back,
                    onTap: AppTabs.backToProfile,
                  ),
                ),
              Text(
                title,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryColor,
                ),
              ),
              if (trailing != null)
                Align(alignment: Alignment.centerRight, child: trailing),
            ],
          ),
        );
      },
    );
  }
}