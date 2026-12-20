import 'package:bookivia/constants/book_constants.dart';
import 'package:bookivia/constants/constant.dart';
import 'package:bookivia/controllers/cart_controller.dart';
import 'package:bookivia/controllers/home_controller.dart';
import 'package:bookivia/controllers/notifications_controller.dart';
import 'package:bookivia/models/book.dart';
import 'package:bookivia/models/category_books_args.dart';
import 'package:bookivia/models/see_all_args.dart';
import 'package:bookivia/screens/book_details_screen.dart';
import 'package:bookivia/screens/cart_screen.dart';
import 'package:bookivia/screens/category_books_screen.dart';
import 'package:bookivia/screens/notifications_screen.dart';
import 'package:bookivia/screens/search_screen.dart';
import 'package:bookivia/screens/see_all_screen.dart';
import 'package:bookivia/widgets/home/categories_list.dart';
import 'package:bookivia/widgets/home/home_app_bar.dart';
import 'package:bookivia/widgets/home/home_sections.dart';
import 'package:bookivia/widgets/search/search_field.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static String id = 'home_screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = HomeController();

  @override
  void initState() {
    super.initState();
    _controller.loadBooks();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openSearch() {
    Navigator.pushNamed(context, SearchScreen.id, arguments: _controller.books);
  }

  void _openCategory(String category) {
    Navigator.pushNamed(
      context,
      CategoryBooksScreen.id,
      arguments: CategoryBooksArgs(
        category: category,
        books: _controller.books,
      ),
    );
  }

  void _openBookDetails(Book book) {
    Navigator.pushNamed(context, BookDetailsScreen.id, arguments: book);
  }

  void _openSeeAll(String title) {
    Navigator.pushNamed(
      context,
      SeeAllScreen.id,
      arguments: SeeAllArgs(title: title, books: _controller.books),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
     appBar: PreferredSize(
  preferredSize: const Size.fromHeight(64),
  child: ListenableBuilder(
    listenable: Listenable.merge([
      CartController.instance,
      NotificationsController.instance,
    ]),
    builder: (context, _) => HomeAppBar(
      cartCount: CartController.instance.count,
      hasNotifications: NotificationsController.instance.count > 0,
      onCartTap: () => Navigator.pushNamed(context, CartScreen.id),
      onNotificationsTap: () =>
          Navigator.pushNamed(context, NotificationsScreen.id),
    ),
  ),
),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _controller.loadBooks,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(20),
            child: ListenableBuilder(
              listenable: _controller,
              builder: (context, _) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSearchField(readOnly: true, onTap: _openSearch),
                    const SizedBox(height: 20),
                    const Text(
                      'Categories',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: kPrimaryColor,
                      ),
                    ),
                    const SizedBox(height: 12),
                    CategoriesList(
                      categories: kCategories,
                      onCategoryTap: _openCategory,
                    ),
                    const SizedBox(height: 24),
                    HomeSections(
                      books: _controller.books,
                      isLoading: _controller.isLoading,
                      onBookTap: _openBookDetails,
                      onSeeAll: _openSeeAll,
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}