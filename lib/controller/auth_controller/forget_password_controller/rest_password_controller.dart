import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/core/services/services.dart';
import 'package:government_complaints/data/data_source/remot/auth/forget_password/cahnge_password_data.dart';

import '../../../core/class/dialog_worrning.dart';
import '../../../core/class/statuse_request.dart';
import '../../../core/constant/app_key.dart';
import '../../../core/constant/app_routs.dart';
import '../../../core/function/handiling_data.dart';

abstract class RestPasswordController extends GetxController {
  goToSucsessRestPassword();
}

class RestPasswordControllerImp extends RestPasswordController {
  late TextEditingController password;
  late TextEditingController confirmPassword;
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  ChangePasswordData changePasswordData = ChangePasswordData(Get.find());
  MyServices myServices = Get.find();
  late String email;
  RxBool isLoading = false.obs;
  RxString errMessage = "".obs;
  StatusRequest? statusRequest;

  @override
  goToSucsessRestPassword() async {
    if (formState.currentState!.validate()) {
      isLoading(true);
      errMessage("");
      statusRequest = StatusRequest.loading;
      update();
      var response = await changePasswordData.postChangePAsswordData(
        email,
        password.text,
        confirmPassword.text,
      );
      statusRequest = handilingData(response);
      if (StatusRequest.success == statusRequest) {
        print('0000000000');
        if (response['message'] != null) {
          isLoading(false);
          Get.offNamed(AppRouts.onboardingScreen);
          print('iam in login ');
          Get.snackbar(
            "Welcome",
            "${response['message']}",
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            duration: Duration(seconds: 2),
          );
        }
      } else {
        isLoading(false);
        statusRequest = StatusRequest.failure;
        showCustomDialogWarning('email or password is not correct');
      }
      update();
      isLoading(false);
    }
  }

  @override
  void onInit() {
    password = TextEditingController();
    confirmPassword = TextEditingController();
    email =
        Get.find<MyServices>().sharedprefranec.getString(AppKey.email) ?? "";
    super.onInit();
  }

  @override
  void dispose() {
    password.dispose();
    confirmPassword.dispose();
    super.dispose();
  }
}
