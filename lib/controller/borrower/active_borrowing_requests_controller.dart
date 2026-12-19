import 'package:get/get.dart';

import 'borrower_data_controller.dart';

class ActiveBorrowingRequestsController extends GetxController {
  final BorrowerDataController data = Get.find<BorrowerDataController>();

  RxList<Map<String, dynamic>> get requests => data.activeRequests;
}
