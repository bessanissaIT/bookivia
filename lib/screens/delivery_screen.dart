import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/delivery_controller.dart';
import 'package:bookivia/core/app_snackbar.dart';
import 'package:bookivia/models/delivery_info.dart';
import 'package:bookivia/screens/review_screen.dart';
import 'package:bookivia/widgets/common/square_icon_button.dart';
import 'package:bookivia/widgets/delivery/labeled_field.dart';
import 'package:bookivia/widgets/delivery/payment_option.dart';
import 'package:bookivia/widgets/delivery/section_card.dart';
import 'package:bookivia/widgets/common/total_action_bar.dart';
import 'package:material_ui/material_ui.dart';

class DeliveryScreen extends StatefulWidget {
  const DeliveryScreen({super.key});
  static String id = 'DeliveryScreen';

  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen> {
  final _controller = DeliveryController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

void _onContinue() {
  final info = _controller.validate();
  if (info == null) {
    showAppMessage(context, 'Please fix the highlighted fields');
    return;
  }
  Navigator.pushNamed(context, ReviewScreen.id, arguments: info);
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) {
            final keyboard = MediaQuery.of(context).viewInsets.bottom;

            return Column(
              children: [
                // ---------- الهيدر ----------
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: SquareIconButton(
                          icon: Icons.arrow_back,
                          onTap: () => Navigator.pop(context),
                        ),
                      ),
                      const Text(
                        'Delivery & Payment',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: kPrimaryColor,
                        ),
                      ),
                    ],
                  ),
                ),

                // ---------- المحتوى ----------
                Expanded(
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + keyboard),
                    child: Column(
                      children: [
                        SectionCard(
                          icon: Icons.location_on_outlined,
                          title: 'Delivery Address',
                          children: [
                            LabeledField(
                              label: 'Street Address',
                              hint: 'Street, building, apartment',
                              controller: _controller.streetController,
                              errorText: _controller.errors['street'],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: LabeledField(
                                    label: 'City',
                                    hint: 'City',
                                    controller: _controller.cityController,
                                    errorText: _controller.errors['city'],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: LabeledField(
                                    label: 'Floor / Note',
                                    hint: 'Optional',
                                    controller: _controller.noteController,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        SectionCard(
                          icon: Icons.payments_outlined,
                          title: 'Payment Method',
                          children: [
                            PaymentOption(
                              icon: Icons.local_shipping_outlined,
                              title: 'Cash on Delivery',
                              subtitle: 'Pay when books arrive',
                              selected: _controller.paymentMethod ==
                                  PaymentMethod.cashOnDelivery,
                              onTap: () => _controller
                                  .selectPayment(PaymentMethod.cashOnDelivery),
                            ),
                            const SizedBox(height: 12),
                            PaymentOption(
                              icon: Icons.account_balance_wallet_outlined,
                              title: 'Library Wallet',
                              subtitle: 'Use prepaid Bookivia balance',
                              selected: _controller.paymentMethod ==
                                  PaymentMethod.libraryWallet,
                              onTap: () => _controller
                                  .selectPayment(PaymentMethod.libraryWallet),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // ---------- المجموع + الزر ----------
                TotalActionBar(
                  label: 'Total Amount',
                  total: _controller.total,
                  buttonTitle: 'Continue to Review',
                  onPressed: _onContinue,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}