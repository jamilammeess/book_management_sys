import 'package:get/get.dart';

import '../controller/complaints/show_complaints_controller.dart';
import '../controller/home/home_controller.dart';
import '../controller/notification_controller.dart';
import '../core/class/crud3.dart';
import '../data/data_source/remot/compalints/add_complaints/show_complaints_data.dart';
import '../data/data_source/remot/notes/notes_data.dart';
import '../data/data_source/remot/notification_data.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    // 1. حقن الكلاس الأساسي للعمليات (تأكد من اسم الكلاس هل هو Crud أم Crud3)
    Get.put(Crud(), permanent: true);

    // 2. حقن الهوم كنترولر (لأنه يعمل في الخلفية دائماً)
    Get.put(HomeControllerImp());

    // 3. حقن الـ Data Sources
    Get.lazyPut(() => NotificationData(Get.find<Crud>()), fenix: true);
    Get.lazyPut(() => ShowComplaintsData(Get.find<Crud>()), fenix: true);

    // 4. حقن الـ Controllers (استخدام fenix: true ضروري جداً مع lazyPut)
    Get.lazyPut(() => NotificationController(), fenix: true);

    // أضف هذا في InitialBindings
    Get.lazyPut(() => NotesData(Get.find<Crud>()), fenix: true);

    Get.lazyPut<ShowComplaintsImp>(() => ShowComplaintsImp(), fenix: true);
  }
}
