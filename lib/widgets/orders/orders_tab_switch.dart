import 'package:bookivia/constants/constant.dart';
import 'package:material_ui/material_ui.dart';

class OrdersTabSwitch extends StatelessWidget {
  const OrdersTabSwitch({
    super.key,
    required this.showArchive,
    required this.onChanged,
  });

  final bool showArchive;
  final ValueChanged<bool> onChanged;

  Widget _tab(String text, bool archive) {
    final selected = showArchive == archive;

    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(archive),
        child: Container(
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? kPrimaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: kContainerColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black12, width: 1.5),
      ),
      child: Row(children: [_tab('Current', false), _tab('Archive', true)]),
    );
  }
}