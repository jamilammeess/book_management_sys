import 'package:get/get.dart';

import '../../controller/borrower/active_borrowing_requests_controller.dart';
import '../../controller/borrower/book_details_controller.dart';
import '../../controller/borrower/borrower_home_controller.dart';
import '../../controller/borrower/borrower_notifications_controller.dart';
import '../../controller/borrower/borrower_profile_controller.dart';
import '../../controller/borrower/borrowing_history_controller.dart';
import '../../controller/borrower/borrowing_request_controller.dart';
import '../../controller/borrower/browse_books_controller.dart';
import '../../controller/borrower/favorites_controller.dart';

abstract class _BorrowerBinding extends Bindings {
  void registerScreenControllers();

  @override
  void dependencies() {
    registerScreenControllers();
  }
}

class BorrowerHomeBinding extends _BorrowerBinding {
  @override
  void registerScreenControllers() {
    Get.lazyPut<BorrowerHomeController>(
      () => BorrowerHomeController(),
      fenix: true,
    );
    Get.lazyPut<BrowseBooksController>(
      () => BrowseBooksController(),
      fenix: true,
    );
    Get.lazyPut<ActiveBorrowingRequestsController>(
      () => ActiveBorrowingRequestsController(),
      fenix: true,
    );
    Get.lazyPut<BorrowerProfileController>(
      () => BorrowerProfileController(),
      fenix: true,
    );
  }
}

class BrowseBooksBinding extends _BorrowerBinding {
  @override
  void registerScreenControllers() {
    Get.lazyPut<BrowseBooksController>(
      () => BrowseBooksController(),
      fenix: true,
    );
  }
}

class BookDetailsBinding extends _BorrowerBinding {
  @override
  void registerScreenControllers() {
    Get.lazyPut<BookDetailsController>(
      () => BookDetailsController(),
      fenix: true,
    );
  }
}

class FavoritesBinding extends _BorrowerBinding {
  @override
  void registerScreenControllers() {
    Get.lazyPut<FavoritesController>(() => FavoritesController(), fenix: true);
  }
}

class BorrowingRequestBinding extends _BorrowerBinding {
  @override
  void registerScreenControllers() {
    Get.lazyPut<BorrowingRequestController>(
      () => BorrowingRequestController(),
      fenix: true,
    );
  }
}

class ActiveBorrowingRequestsBinding extends _BorrowerBinding {
  @override
  void registerScreenControllers() {
    Get.lazyPut<ActiveBorrowingRequestsController>(
      () => ActiveBorrowingRequestsController(),
      fenix: true,
    );
  }
}

class BorrowingHistoryBinding extends _BorrowerBinding {
  @override
  void registerScreenControllers() {
    Get.lazyPut<BorrowingHistoryController>(
      () => BorrowingHistoryController(),
      fenix: true,
    );
  }
}

class BorrowerNotificationsBinding extends _BorrowerBinding {
  @override
  void registerScreenControllers() {
    Get.lazyPut<BorrowerNotificationsController>(
      () => BorrowerNotificationsController(),
      fenix: true,
    );
  }
}

class BorrowerProfileBinding extends _BorrowerBinding {
  @override
  void registerScreenControllers() {
    Get.lazyPut<BorrowerProfileController>(
      () => BorrowerProfileController(),
      fenix: true,
    );
  }
}
