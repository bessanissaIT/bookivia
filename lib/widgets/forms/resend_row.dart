import 'package:material_ui/material_ui.dart';

class ResendRow extends StatelessWidget {
  const ResendRow({
    super.key,
    required this.timerText,
    required this.canResend,
    required this.onResend,
  });

  final String timerText;
  final bool canResend;
  final VoidCallback onResend;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Text(
              'Resend code in ',
              style: TextStyle(fontSize: 14, color: Color(0xFF52607C)),
            ),
            Text(
              timerText,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF243B67),
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: canResend ? onResend : null,
          child: Text(
            'Resend Code',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: canResend
                  ? const Color(0xFF243B67)
                  : const Color(0xFF52607C).withValues(alpha: 0.5),
            ),
          ),
        ),
      ],
    );
  }
}