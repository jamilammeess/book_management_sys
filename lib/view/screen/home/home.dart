import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:government_complaints/core/loclization/changelocal.dart';

import '../../../controller/home/home_controller.dart';
import '../../../core/constant/app_color.dart';
import '../../../core/services/theam_services.dart';

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final HomeControllerImp controller = Get.put(HomeControllerImp());
  final LocaleController controllerL = Get.put(LocaleController());

  @override
  Widget build(BuildContext context) {
    return // في ملف HomeScreen.dart
    GetBuilder<HomeControllerImp>(
      builder: (controller) => Scaffold(
        key: scaffoldKey,
        backgroundColor: AppColor.backGroundColor2,
        drawer: Drawer(
          backgroundColor: AppColor.backGroundColor2,
          child: Column(
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: AppColor.backGroundColor),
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
                leading: Icon(Icons.language, color: AppColor.chosenText),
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
          builder: (_) {
            return GNav(
              iconSize: 30,
              textStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColor.white,
              ),
              mainAxisAlignment: MainAxisAlignment.center,
              gap: 10,

              activeColor: Colors.white,

              color: Colors.grey[600],
              backgroundColor: Colors.grey.withOpacity(0.3),
              tabBackgroundColor: AppColor.backGroundColor,
              // لون الخلفية عند التفعيل
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              curve: Curves.easeInOut,
              // حركة الانتقال
              duration: const Duration(milliseconds: 400),
              selectedIndex: controller.currentIndex,
              onTabChange: (index) => controller.goToPage(index),
              tabs: [
                GButton(
                  // padding: EdgeInsets.all(10),
                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  icon: Icons.person,
                  text: 'Profile'.tr,
                  style: GnavStyle.google,
                ),
                GButton(
                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  // padding: EdgeInsets.all(10),
                  icon: Icons.home_filled,
                  text: 'Home'.tr,
                ),
                GButton(
                  // padding: EdgeInsets.all(10),
                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  icon: Icons.list_alt,

                  text: 'Complaints'.tr,
                ),
              ],
            );
          },
        ),
        body: GetBuilder<HomeControllerImp>(
          builder: (_) =>
              controller.pages[controller.currentIndex](scaffoldKey),
        ),
      ),
    );
  }
}
