import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:government_complaints/controller/auth_controller/onboardin_screen_controller.dart';

import '../../core/class/statuse_request.dart';
import '../../core/constant/app_key.dart';
import '../../core/function/handiling_data.dart';
import '../../core/services/services.dart';
import '../../data/data_source/remot/auth/verify_resgister_otp_data.dart';

abstract class VerifyRegisterController extends GetxController {
  goToSucsessRegister(String verifyCode);
}

class VerifyRegisterControllerImp extends VerifyRegisterController {
  OnboardingScreenControllerImp controller = Get.put(
    OnboardingScreenControllerImp(),
  );
  verifyRegisterData verifyData = verifyRegisterData(Get.find());
  StatusRequest? statusRequest;
  MyServices myServices = Get.find();
  late String email;

  RxBool isLoading = false.obs;
  RxString errMessage = "".obs;

  @override
  void onInit() {
    email =
        Get.find<MyServices>().sharedprefranec.getString(AppKey.identifier) ??
        "";
    super.onInit();
  }

  @override
  goToSucsessRegister(verifyCode) async {
    // isLoading(true);
    // errMessage("");
    statusRequest = StatusRequest.loading;
    update();
    print('iam in controller');
    var response = await verifyData.posVerifytData(
      email,
      verifyCode.toString(),
    );
    statusRequest = handilingData(response);
    if (StatusRequest.success == statusRequest) {
      print('iam in otp verify ');
      isLoading(false);
      controller.pagePlusOne();
    } else {
      isLoading(false);
      statusRequest = StatusRequest.failure;
    }
    update();
    isLoading(false);
    // showCustomDialogWarning(response['error'] ?? "error");
  }
}
