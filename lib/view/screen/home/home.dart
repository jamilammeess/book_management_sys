import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/core/loclization/changelocal.dart';

import '../../../controller/home/home_controller.dart';
import '../../../core/constant/library_theme.dart';
import '../../../core/services/theam_services.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final HomeControllerImp controller = Get.find<HomeControllerImp>();
  final LocaleController controllerL = Get.find<LocaleController>();

  @override
  Widget build(BuildContext context) {
    return // في ملف HomeScreen.dart
    GetBuilder<HomeControllerImp>(
      builder: (controller) => Scaffold(
        key: scaffoldKey,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        drawer: Drawer(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          child: Column(
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(color: LibraryTheme.navy),
                child: Center(
                  child: Text(
                    "Main list".tr,
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
              ListTile(
                leading: Icon(
                  Get.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                ),
                title: Text(Get.isDarkMode ? "Light Mode".tr : "Dark Mode".tr),
                onTap: () {
                  ThemeService().switchTheme();
                  Get.find<HomeControllerImp>().update(); // تبديل وحفظ الثيم
                  Get.back(); // إغلاق الدرور بعد الضغط
                },
              ),
              ListTile(
                leading: const Icon(Icons.language),
                // أيقونة اللغة
                title: Text(
                  Get.locale?.languageCode == "ar" ? "English" : "العربية",
                ),
                onTap: () {
                  if (Get.locale?.languageCode == "ar") {
                    controllerL.changelange("en");
                  } else {
                    controllerL.changelange("ar");
                  }
                  Get.back(); // إغلاق الـ Drawer
                },
              ),
            ],
          ),
        ),
        bottomNavigationBar: GetBuilder<HomeControllerImp>(
          builder: (_) => NavigationBar(
            height: 72,
            selectedIndex: controller.currentIndex,
            onDestinationSelected: controller.goToPage,
            indicatorColor: LibraryTheme.blueLight,
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_outlined),
                selectedIcon: const Icon(
                  Icons.home_filled,
                  color: LibraryTheme.navy,
                ),
                label: 'Home'.tr,
              ),
              NavigationDestination(
                icon: const Icon(Icons.search_rounded),
                label: 'Browse'.tr,
              ),
              NavigationDestination(
                icon: const Icon(Icons.assignment_outlined),
                label: 'My requests'.tr,
              ),
              NavigationDestination(
                icon: const Icon(Icons.person_outline_rounded),
                label: 'Profile'.tr,
              ),
            ],
          ),
        ),
        body: GetBuilder<HomeControllerImp>(
          builder: (_) =>
              controller.pages[controller.currentIndex](scaffoldKey),
        ),
      ),
    );
  }
}
