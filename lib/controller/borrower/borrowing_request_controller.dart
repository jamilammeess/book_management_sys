import 'package:get/get.dart';

import 'borrower_data_controller.dart';

class BorrowingRequestController extends GetxController {
  final BorrowerDataController data = Get.find<BorrowerDataController>();

  Map<String, dynamic>? get selectedBook {
    final argument = Get.arguments;
    if (argument is Map<String, dynamic>) return argument;
    if (argument is Map) return Map<String, dynamic>.from(argument);
    return null;
  }

  bool get canBorrow {
    final quantity = selectedBook?['available_quantity'];
    return quantity is num && quantity > 0;
  }

  Future<bool> submit(Map<String, dynamic> request) {
    final book = selectedBook;
    if (book == null || !canBorrow) return Future.value(false);
    return data.submitBorrowingRequest(request, book: book);
  }
}
