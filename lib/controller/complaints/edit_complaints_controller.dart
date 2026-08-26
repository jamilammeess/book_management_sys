import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/class/dialog_worrning.dart';
import '../../core/class/statuse_request.dart';
import '../../core/function/handiling_data.dart';
import '../../core/services/services.dart';
import '../../data/data_source/remot/compalints/add_complaints/edit_complaints_data.dart'
    show EditComplaintsData;
import '../add_multi_image_controller.dart';
import '../home/home_controller.dart' show HomeControllerImp;

abstract class EditComplaintsController extends GetxController {
  nextStep(int val);

  lastStep();

  onTapStep(int val);

  setTotalSteps(int step);

  selectGovernment(int index);

  editComplaints();

  getSuccess();

  governmentSelected();
}

class EditComplaintsControllerImp extends EditComplaintsController {
  GlobalKey<FormState> formState1 = GlobalKey<FormState>();
  GlobalKey<FormState> formState2 = GlobalKey<FormState>();
  GlobalKey<FormState> formState3 = GlobalKey<FormState>();
  int currentStep = 0;
  int numberOfPackages = 0;
  int totalSteps = 0;
  int selectedGovernmentIndex = -1;
  int? selectedGovernment;

  EditComplaintsData editComplaintsData = EditComplaintsData(Get.find());
  HomeControllerImp homeControllerImp = Get.find();
  late TextEditingController problemType;
  late TextEditingController location;
  late TextEditingController description;
  StatusRequest? statusRequest;

  MyServices myServices = Get.find();
  RxBool isLoading = false.obs;
  RxString errMessage = "".obs;
  late int citizenId;
  late int complaintsId;

  //-------------

  @override
  void onInit() {
    problemType = TextEditingController();
    location = TextEditingController();
    description = TextEditingController();
    complaintsId = Get.arguments["complaints_id"];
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
  editComplaints() async {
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
    var response = await editComplaintsData.editComplaintsData(
      complaintsId,
      selectedGovernment.toString(),
      problemType.text,
      location.text,
      description.text,
      files, // الصور
    );
    statusRequest = handilingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status"] == "success") {
        isLoading(false);
        Get.back();
        homeControllerImp.goToHomepage();
        getSuccess();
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
    Get.back();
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
