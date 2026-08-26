import 'dart:ui';

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../services/services.dart';

class LocaleController extends GetxController {
  Locale? language;
  MyServices myservcontroller = Get.put(MyServices());

  changelange(String langcode) {
    Locale locale = Locale(langcode);
    myservcontroller.sharedprefranec.setString("lang", langcode);
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    String? sharedpreflang = myservcontroller.sharedprefranec.getString("lang");
    if (sharedpreflang == "ar") {
      language = Locale("ar");
    } else if (sharedpreflang == "en") {
      language = Locale("en");
    } else {
      language = Locale(Get.deviceLocale!.languageCode);
    }
    super.onInit();
  }
}
