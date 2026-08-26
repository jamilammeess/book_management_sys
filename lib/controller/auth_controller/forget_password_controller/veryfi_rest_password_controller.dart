import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:government_complaints/core/services/services.dart';

import '../../../core/class/dialog_worrning.dart';
import '../../../core/class/statuse_request.dart';
import '../../../core/constant/app_key.dart';
import '../../../core/constant/app_routs.dart';
import '../../../core/function/handiling_data.dart';
import '../../../data/data_source/remot/auth/forget_password/verify_reset_password-data.dart';
import '../../../data/data_source/remot/auth/verify_resgister_otp_data.dart';

abstract class VerifyRestPasswordController extends GetxController {
  checkCode(String verifyCode);
}

class VerifyRestPasswordControllerImp extends VerifyRestPasswordController {
  MyServices myServices = Get.find();
  verifyResetPasswordData verifyData = verifyResetPasswordData(Get.find());
  StatusRequest? statusRequest;

  RxBool isLoading = false.obs;
  RxString errMessage = "".obs;
  late String email;

  @override
  void onInit() {
    email =
        Get.find<MyServices>().sharedprefranec.getString(AppKey.email) ?? "";
    super.onInit();
  }

  @override
  checkCode(verifyCode) async {
    isLoading(true);
    errMessage("");
    statusRequest = StatusRequest.loading;
    update();
    print('iam in controller reset password');
    var response = await verifyData.posVerifytData(
      email,
      verifyCode.toString(),
    );
    statusRequest = handilingData(response);
    if (StatusRequest.success == statusRequest) {
      print('iam in otp verify reset password ');
      isLoading(false);
      Get.offNamed(AppRouts.newPassword);
    } else {
      isLoading(false);
      statusRequest = StatusRequest.failure;
      showCustomDialogWarning('the code is nit correct or expired ');
    }
    update();
    isLoading(false);
  }
}
