import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyServices extends GetxService {
  late SharedPreferences sharedprefranec;

  Future<MyServices> init() async {
    sharedprefranec = await SharedPreferences.getInstance();
    return this;
  }
}

Future initserv() async {
  await Get.putAsync<MyServices>(() async => await MyServices().init());
}
