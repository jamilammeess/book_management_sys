import 'package:get/get.dart';

import '../controller/home/home_controller.dart';
import '../controller/borrower/borrower_data_controller.dart';
import '../core/class/crud3.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    // 1. حقن الكلاس الأساسي للعمليات (تأكد من اسم الكلاس هل هو Crud أم Crud3)
    Get.put(Crud(), permanent: true);

    // 2. حقن الهوم كنترولر (لأنه يعمل في الخلفية دائماً)
    Get.put(HomeControllerImp());

    Get.put(BorrowerDataController(), permanent: true);
  }
}
