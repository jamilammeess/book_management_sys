import 'package:get/get.dart';

import '../../data/data_model/book.dart';
import 'borrower_data_controller.dart';

class BorrowingHistoryController extends GetxController {
  final BorrowerDataController data = Get.find<BorrowerDataController>();

  RxList<Map<String, dynamic>> get history => data.borrowingHistory;

  List<Book> booksFor(Map<String, dynamic> record) {
    final ids = record['book_ids'];
    if (ids is! List) return [];
    return ids
        .whereType<String>()
        .map(data.findBook)
        .whereType<Book>()
        .toList();
  }
}
