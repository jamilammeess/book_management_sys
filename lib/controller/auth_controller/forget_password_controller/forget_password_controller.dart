import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../core/class/dialog_worrning.dart';
import '../../../core/class/statuse_request.dart';
import '../../../core/constant/app_routs.dart';
import '../../../core/function/handiling_data.dart';
import '../../../core/services/services.dart';
import '../../../data/data_source/remot/auth/forget_password/chick_email_data.dart';

abstract class ForgetPasswordController extends GetxController {
  checkEmail();
  goToVaryfacation();
}

class ForgetPasswordControllerImp extends ForgetPasswordController {
  late TextEditingController identifier;
  GlobalKey<FormState> formState = GlobalKey<FormState>();

  ForgetPasswordData forgetPasswordData = ForgetPasswordData(Get.find());
  StatusRequest? statusRequest;
  MyServices myServices = Get.find();
  RxBool isLoading = false.obs;
  RxString errMessage = "".obs;

  @override
  checkEmail() {
    // TODO: implement checkEmail
    throw UnimplementedError();
  }

  @override
  goToVaryfacation() async {
    if (formState.currentState!.validate()) {
      isLoading(true);
      errMessage("");
      statusRequest = StatusRequest.loading;
      update();
      var response = await forgetPasswordData.postCheckEmailData(
        identifier.text,
      );
      statusRequest = handilingData(response);
      if (StatusRequest.success == statusRequest) {
        print('0000000000');
        if (response['otp'] != null) {
          print('iam in check email ');
          isLoading(false);
          myServices.sharedprefranec.setString('email', identifier.text);
          Get.offNamed(AppRouts.veryfiForgetPassword);
          Get.snackbar(
            "check email",
            "enter code with 4 digits have you received",
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            duration: Duration(seconds: 2),
          );
        }
      } else {
        isLoading(false);
        statusRequest = StatusRequest.failure;
        showCustomDialogWarning('email is not correct');
      }
      update();
    }
  }

  @override
  void onInit() {
    identifier = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    identifier.dispose();
    super.dispose();
  }
}
