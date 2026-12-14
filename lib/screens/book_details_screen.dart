import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/book_details_controller.dart';
import 'package:bookivia/core/app_snackbar.dart';
import 'package:bookivia/models/book.dart';
import 'package:bookivia/widgets/book_details/book_cover_hero.dart';
import 'package:bookivia/widgets/book_details/book_details_header.dart';
import 'package:bookivia/widgets/common/bottom_action_bar.dart';
import 'package:bookivia/widgets/book_details/category_chip.dart';
import 'package:bookivia/widgets/book_details/description_card.dart';
import 'package:bookivia/widgets/book_details/price_quantity_card.dart';
import 'package:bookivia/widgets/book_details/return_date_field.dart';
import 'package:material_ui/material_ui.dart';
import 'package:bookivia/controllers/cart_controller.dart';

class BookDetailsScreen extends StatefulWidget {
  const BookDetailsScreen({super.key});
  static String id = 'BookDetailsScreen';

  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();
}

class _BookDetailsScreenState extends State<BookDetailsScreen> {
  BookDetailsController? _controller;

  // الـ arguments ما بتتوفر بـ initState
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;

    final book = ModalRoute.of(context)!.settings.arguments as Book;
    _controller = BookDetailsController(book: book);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final c = _controller!;
    final picked = await showDatePicker(
      context: context,
      initialDate: c.returnDate ?? c.firstDate,
      firstDate: c.firstDate,
      lastDate: c.lastDate,
    );
    if (picked != null) c.setReturnDate(picked);
  }

 void _onAddToCart() {
  final error = _controller!.validate();
  if (error != null) {
    showAppMessage(context, error);
    return;
  }

  final c = _controller!;
  final cartError = CartController.instance.addItem(c.book, c.returnDate!);
  if (cartError != null) {
    showAppMessage(context, cartError);
    return;
  }
  showAppMessage(context, 'Added to borrowing cart');
}

  @override
  Widget build(BuildContext context) {
    final controller = _controller!;
    final book = controller.book;
    final inStock = book.quantity > 0;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            return Column(
              children: [
                BookDetailsHeader(
                  isFavorite: controller.isFavorite,
                  onBack: () => Navigator.pop(context),
                  onFavoriteTap: controller.toggleFavorite,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        BookCoverHero(coverUrl: book.coverUrl),
                        const SizedBox(height: 16),
                        CategoryChip(category: book.category),
                        const SizedBox(height: 8),
                        Text(
                          book.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: kPrimaryColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          book.author,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 20),
                        PriceQuantityCard(
                          price: book.price,
                          quantity: book.quantity,
                        ),
                        const SizedBox(height: 16),
                        DescriptionCard(description: book.description),
                        const SizedBox(height: 16),
                        ReturnDateField(
                          dateText: controller.returnDateText,
                          maxDays: BookDetailsController.maxBorrowDays,
                          onTap: _pickDate,
                        ),
                      ],
                    ),
                  ),
                ),
                BottomActionBar(
                  title: inStock ? 'Add to Borrowing Cart' : 'Out of stock',
                  onPressed: inStock ? _onAddToCart : () {},
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}