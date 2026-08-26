import 'package:get/get.dart';
import 'package:government_complaints/core/constant/app_key.dart';

import '../../core/class/statuse_request.dart';
import '../../core/function/handiling_data.dart';
import '../../core/services/services.dart';
import '../../data/data_source/remot/notes/notes_data.dart';

abstract class NotesController extends GetxController {
  getAllNotesForCitizens();
}

class NotesControllerImp extends NotesController {
  List notes = [];

  // استخدم late لضمان عدم البحث في الذاكرة إلا عند الاحتياج الفعلي
  late MyServices myServices;
  late NotesData notesData;
  late String? nationalNumber;

  StatusRequest statusRequest = StatusRequest.none;

  @override
  void onInit() {
    // نقوم بالتعريف هنا داخل onInit لضمان استقرار الحقن
    myServices = Get.find();
    notesData = Get.find();
    nationalNumber = myServices.sharedprefranec.getString(
      AppKey.nationalNumber,
    );
    getAllNotesForCitizens();
    super.onInit();
  }

  @override
  getAllNotesForCitizens() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await notesData.showAllNotes(nationalNumber!);
    statusRequest = handilingData(response);

    if (StatusRequest.success == statusRequest) {
      if (response["status"] == "success") {
        notes.clear();
        notes.addAll(response["notes"]);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }
}
