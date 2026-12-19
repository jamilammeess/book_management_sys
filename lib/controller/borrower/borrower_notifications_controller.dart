import 'package:get/get.dart';

import 'borrower_data_controller.dart';

class BorrowerNotificationsController extends GetxController {
  final BorrowerDataController data = Get.find<BorrowerDataController>();

  RxList<Map<String, dynamic>> get notifications => data.notifications;
}
