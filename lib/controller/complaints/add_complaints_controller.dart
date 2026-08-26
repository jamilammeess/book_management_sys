import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/class/dialog_worrning.dart';
import '../../core/class/statuse_request.dart';
import '../../core/constant/app_key.dart';
import '../../core/function/handiling_data.dart';
import '../../core/services/services.dart';
import '../../data/data_source/remot/compalints/add_complaints/add_complaints_data.dart';
import '../add_multi_image_controller.dart';
import '../home/home_controller.dart' show HomeControllerImp;

abstract class AddComplaintsController extends GetxController {
  nextStep(int val);

  lastStep();

  onTapStep(int val);

  setTotalSteps(int step);

  selectGovernment(int index);

  addComplaints();

  getSuccess();

  governmentSelected();
}

class AddComplaintsControllerImp extends AddComplaintsController {
  GlobalKey<FormState> formState1 = GlobalKey<FormState>();
  GlobalKey<FormState> formState2 = GlobalKey<FormState>();
  GlobalKey<FormState> formState3 = GlobalKey<FormState>();
  int currentStep = 0;
  int numberOfPackages = 0;
  int totalSteps = 0;
  int selectedGovernmentIndex = -1;
  int? selectedGovernment;
  late String? fcmToke;
  AddComplaintsData addComplaintsData = AddComplaintsData(Get.find());
  HomeControllerImp homeControllerImp = Get.find();
  late TextEditingController problemType;
  late TextEditingController location;
  late TextEditingController description;
  StatusRequest? statusRequest;

  MyServices myServices = Get.find();
  RxBool isLoading = false.obs;
  RxString errMessage = "".obs;
  late int citizenId;

  //-------------

  @override
  void onInit() {
    problemType = TextEditingController();
    location = TextEditingController();
    description = TextEditingController();
    citizenId = myServices.sharedprefranec.getInt(AppKey.userId) ?? 0;
    fcmToke = myServices.sharedprefranec.getString(AppKey.fcmToken) ?? "";
    super.onInit();
  }

  @override
  void dispose() {
    problemType.dispose();
    location.dispose();
    description.dispose();
    super.dispose();
  }

  @override
  void selectGovernment(int index) {
    selectedGovernmentIndex = index;
    governmentSelected();
    update();
  }

  @override
  governmentSelected() {
    selectedGovernment = selectedGovernmentIndex + 1;
  }

  @override
  setTotalSteps(int step) {
    totalSteps = step;
  }

  @override
  onTapStep(int val) {
    if (val > 0 && val < totalSteps) {
      currentStep = val;
      update();
    }
  }

  @override
  lastStep() {
    if (currentStep > 0) {
      currentStep--;
      update();
    }
  }

  @override
  nextStep(int val) {
    if (currentStep == 0 && selectedGovernmentIndex == -1) {
      Get.snackbar("Warning", "Please select a government entity");
      return;
    }
    if (currentStep < val - 1) {
      currentStep++;
      update();
    }
  }

  @override
  addComplaints() async {
    isLoading(true);
    errMessage("");
    statusRequest = StatusRequest.loading;
    update();

    print('iam in controller');

    // تحويل الصور المختارة إلى List<File>
    List<File> files = Get.find<AddMultiImageController>().list
        .map((path) => File(path))
        .toList();

    // إرسال البيانات مع النصوص والصور
    var response = await addComplaintsData.addComplaintsData(
      citizenId,
      selectedGovernment.toString(),
      problemType.text,
      location.text,
      description.text,
      files, // الصور
    );
    statusRequest = handilingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status"] == "success") {
        print("======================>$fcmToke");
        isLoading(false);
        getSuccess();
        homeControllerImp.goToHomepage();
        resetAllData();
      } else {
        isLoading(false);
        statusRequest = StatusRequest.failure;
        showCustomDialogWarning(response['message']);
      }
    }

    update();
    isLoading(false);
  }

  void resetAllData() {
    // 1. تفريغ النصوص
    problemType.clear();
    location.clear();
    description.clear();

    // 2. إعادة تعيين الخطوات واختيار الجهة
    currentStep = 0;
    selectedGovernmentIndex = -1;
    selectedGovernment = null;

    // 3. تفريغ الصور من المتحكم الخاص بها
    Get.find<AddMultiImageController>().list.clear();

    // 4. تحديث الحالة
    statusRequest = StatusRequest.none;
    update();
  }

  @override
  getSuccess() {
    Get.snackbar(
      "Success",
      "تم تقديم الشكوى بنجاح",
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
      duration: Duration(seconds: 2),
    );
  }
}
