import 'package:get/get.dart';

import '../../core/loclization/changelocal.dart';
import '../../core/services/theam_services.dart';
import 'borrower_data_controller.dart';

class BorrowerProfileController extends GetxController {
  final BorrowerDataController data = Get.find<BorrowerDataController>();
  final LocaleController localeController = Get.find<LocaleController>();

  RxMap<String, String> get profile => data.borrowerProfile;

  void toggleLanguage() {
    localeController.changelange(
      Get.locale?.languageCode == 'ar' ? 'en' : 'ar',
    );
  }

  void toggleTheme() => ThemeService().switchTheme();
}
