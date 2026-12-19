import 'package:get/get.dart';

import 'borrower_data_controller.dart';

class BookDetailsController extends GetxController {
  final BorrowerDataController data = Get.find<BorrowerDataController>();

  Map<String, dynamic>? get book {
    final argument = Get.arguments;
    if (argument is Map<String, dynamic>) return argument;
    if (argument is Map) return Map<String, dynamic>.from(argument);
    return null;
  }

  bool isFavorite(String bookId) => data.isFavorite(bookId);

  void toggleFavorite(String bookId) => data.toggleFavorite(bookId);
}
