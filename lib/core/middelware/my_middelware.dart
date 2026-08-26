import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/routes/route_middleware.dart';

import '../constant/app_routs.dart';
import '../services/services.dart';

class MyMiddelware extends GetMiddleware {
  MyServices myServices = Get.put(MyServices());
  @override
  int? priority = 1;
  @override
  RouteSettings? redirect(String? route) {
    if (myServices.sharedprefranec.getString("step") == "1") {
      return const RouteSettings(name: AppRouts.homePage);
      // else if (myServices.sharedprefranec.getString("step") == "2") {
      //   return const RouteSettings(name: AppRouts.homePage);
    }
    return null;
  }
}
