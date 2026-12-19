import 'package:get/get.dart';

import '../../data/data_model/book.dart';
import '../../data/test_remote_data.dart';
import 'borrower_data_controller.dart';

class BorrowerHomeController extends GetxController {
  final BorrowerDataController data = Get.find<BorrowerDataController>();

  List<String> categories({required bool isArabic}) =>
      isArabic ? TestRemoteData.categoriesAr : TestRemoteData.categoriesEn;

  List<Book> get availablePreview =>
      data.books.where((book) => book.availableQuantity > 0).take(4).toList();

  void updateSearch(String value) => data.searchQuery.value = value;

  void selectCategory(String category) =>
      data.selectedCategory.value = category;

  Map<String, dynamic> bookDetailsArguments(
    Book book, {
    required bool isArabic,
  }) => data.bookDetailsArguments(book, isArabic: isArabic);
}
