import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/core/constant/app_key.dart';

import '../../core/class/statuse_request.dart';
import '../../core/constant/app_routs.dart';
import '../../core/services/services.dart';
import '../../data/data_source/remot/auth/login.dart';

abstract class LoginController extends GetxController {
  login();

  gotoForgetPassword();
}

class LoginControllerImp extends LoginController {
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  LoginData loginData = LoginData(Get.find());
  late TextEditingController identifier;

  late TextEditingController password;

  late String fcmToken;

  StatusRequest? statusRequest;
  MyServices myServices = Get.find();
  Map<String, dynamic> userData = {};
  RxBool isLoading = false.obs;
  RxString errMessage = "".obs;

  @override
  Future<void> login() async {
    Get.toNamed(AppRouts.homePage);
    // if (formState.currentState!.validate()) {
    //   isLoading(true);
    //   errMessage("");
    //   statusRequest = StatusRequest.loading;
    //   update();
    //   var response = await loginData.postLoginData(
    //     identifier.text,
    //     password.text,
    //     fcmToken.toString(),
    //   );
    //   statusRequest = handilingData(response);
    //   if (StatusRequest.success == statusRequest) {
    //     print('0000000000');
    //     if (response["status"] == "success") {
    //       print('iam in login ');
    //       print('token ${response['user']['token']}');
    //       await saveToken(response['user']['token']);
    //       userData.addAll(response);
    //       print('iam in LOGIN ');
    //       if (userData.isNotEmpty) isLoading(false);
    //       myServices.sharedprefranec.setString('step', '1');
    //       myServices.sharedprefranec.setInt(
    //         'user_id',
    //         response['user']['citizen']['id'],
    //       );
    //       myServices.sharedprefranec.setString(
    //         'national_number',
    //         response['user']['citizen']['national_number'],
    //       );
    //       Get.offNamed(AppRouts.homePage);
    //       // print('iam in login ');
    //       Get.snackbar(
    //         "Welcome",
    //         "created acount successfully ",
    //         backgroundColor: Colors.green,
    //         colorText: Colors.white,
    //         snackPosition: SnackPosition.TOP,
    //         duration: Duration(seconds: 2),
    //       );
    //       print(
    //         "======================== user id ================================>${userData['user']["citizen"]["id"]}",
    //       );
    //       print(
    //         "======================== user id ================================>${userData['user']["citizen"]["national_number"]}",
    //       );
    //     }
    //   } else {
    //     isLoading(false);
    //     statusRequest = StatusRequest.failure;
    //     showCustomDialogWarning('email or password is not correct');
    //   }
    //   update();
    //   isLoading(false);
    // }
  }

  @override
  void onInit() {
    identifier = TextEditingController();
    password = TextEditingController();
    fcmToken = myServices.sharedprefranec.getString(AppKey.fcmToken) ?? "";
    // Get.lazyPut(() => MyServices());
    super.onInit();
  }

  @override
  void dispose() {
    identifier.dispose();

    password.dispose();
    super.dispose();
  }

  @override
  gotoForgetPassword() {
    Get.toNamed(AppRouts.forgetPasswordScreen);
  }
}
