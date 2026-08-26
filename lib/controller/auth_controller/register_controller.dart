import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/core/constant/app_key.dart';

import '../../core/class/dialog_worrning.dart';
import '../../core/class/statuse_request.dart';
import '../../core/function/handiling_data.dart';
import '../../core/services/services.dart';
import '../../data/data_source/remot/auth/signup.dart';
import 'onboardin_screen_controller.dart';

abstract class RegisterController extends GetxController {
  signup();
}

class RegisterControllerImp extends RegisterController {
  OnboardingScreenControllerImp controller = Get.put(
    OnboardingScreenControllerImp(),
  );
  GlobalKey<FormState> formState = GlobalKey<FormState>();

  SignUpData signUpData = SignUpData(Get.find());
  late TextEditingController identifier;
  late TextEditingController f_name;
  late TextEditingController l_name;
  late TextEditingController national_number;
  late TextEditingController password;
  late TextEditingController password_confirmation;
  late String fcmToken;

  StatusRequest? statusRequest;
  MyServices myServices = Get.find();
  RxBool isLoading = false.obs;
  RxString errMessage = "".obs;

  @override
  signup() async {
    if (formState.currentState!.validate()) {
      // isLoading(true);
      // errMessage("");
      statusRequest = StatusRequest.loading;
      update();
      print('iam in controller');
      var response = await signUpData.postSignUpData(
        f_name.text,
        l_name.text,
        identifier.text,
        national_number.text,
        password.text,
        password_confirmation.text,
        fcmToken.toString(),
      );
      statusRequest = handilingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response["status"] == "success") {
          print('iam in register ');
          print('iam in register ');
          isLoading(false);
          myServices.sharedprefranec.setString(
            AppKey.identifier,
            identifier.text,
          );
          controller.pagePlusOne();
          Get.snackbar(
            "message",
            "${response['message']}",
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            duration: Duration(seconds: 2),
          );
          print('iam in register ');
        }
      } else {
        isLoading(false);
        statusRequest = StatusRequest.failure;
        showCustomDialogWarning(response['error']);
      }
      update();
      isLoading(false);
    }
  }

  @override
  void onInit() {
    f_name = TextEditingController();
    l_name = TextEditingController();
    national_number = TextEditingController();
    identifier = TextEditingController();
    password = TextEditingController();
    password_confirmation = TextEditingController();
    fcmToken = myServices.sharedprefranec.getString(AppKey.fcmToken) ?? "";
    // Get.lazyPut(() => MyServices());
    super.onInit();
  }

  @override
  void dispose() {
    f_name.dispose();
    l_name.dispose();
    national_number.dispose();
    identifier.dispose();
    password_confirmation.dispose();
    password.dispose();
    super.dispose();
  }
}
