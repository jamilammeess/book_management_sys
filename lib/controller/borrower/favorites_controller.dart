import 'package:get/get.dart';

import '../../data/data_model/book.dart';
import 'borrower_data_controller.dart';

class FavoritesController extends GetxController {
  final BorrowerDataController data = Get.find<BorrowerDataController>();

  RxList<String> get favoriteIds => data.favoriteIds;

  List<Book> get books =>
      data.favoriteIds.map(data.findBook).whereType<Book>().toList();

  void removeFavorite(String bookId) => data.toggleFavorite(bookId);

  Map<String, dynamic> bookDetailsArguments(
    Book book, {
    required bool isArabic,
  }) => data.bookDetailsArguments(book, isArabic: isArabic);
}
