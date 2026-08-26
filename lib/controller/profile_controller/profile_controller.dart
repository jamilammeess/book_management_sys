import 'package:get/get.dart';
import 'package:government_complaints/controller/auth_controller/login_controller.dart';

class ProfileController extends GetxController {
  LoginControllerImp controller = Get.put(LoginControllerImp());
  var userData = {};

  @override
  void onInit() {
    userData = controller.userData;
    super.onInit();
  }
}
