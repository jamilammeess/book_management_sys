import 'package:get/get.dart';

import '../../data/data_model/book.dart';
import '../../data/test_remote_data.dart';
import 'borrower_data_controller.dart';

class BrowseBooksController extends GetxController {
  final BorrowerDataController data = Get.find<BorrowerDataController>();

  RxString get searchQuery => data.searchQuery;
  RxString get selectedCategory => data.selectedCategory;
  RxBool get isLoading => data.isLoading;

  List<String> categories({required bool isArabic}) => [
    'All'.tr,
    ...(isArabic ? TestRemoteData.categoriesAr : TestRemoteData.categoriesEn),
  ];

  List<Book> get books => data.filteredBooks();

  void updateSearch(String value) => data.searchQuery.value = value;

  void clearSearch() => data.searchQuery.value = '';

  void selectCategory(String category, {required String allLabel}) {
    data.selectedCategory.value = category == allLabel ? '' : category;
  }

  bool isFavorite(String bookId) => data.isFavorite(bookId);

  void toggleFavorite(String bookId) => data.toggleFavorite(bookId);

  Map<String, dynamic> bookDetailsArguments(
    Book book, {
    required bool isArabic,
  }) => data.bookDetailsArguments(book, isArabic: isArabic);
}
