import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/core/constant/app_routs.dart';
import 'package:government_complaints/view/screen/complaints/add_complaints.dart';

import '../../view/screen/home/home_main.dart';
import '../../view/screen/profile/profile.dart';

abstract class HomeController extends GetxController {
  goToPage(int index);

  goToAddComplaints();

  goToShowComplaints();

  goToNotesPage();

  goToHomepage();

  goToNotificationPage();
}

class HomeControllerImp extends HomeController {
  int currentIndex = 1; // الصفحة الرئيسية كبداية

  @override
  goToPage(index) {
    currentIndex = index;
    update();
  }

  // صفحات التطبيق، كل صفحة تأخذ scaffoldKey
  List<Widget Function(GlobalKey<ScaffoldState>)> pages = [
    (key) => const ProfilePage(),
    (key) => HomeMainContentPage(key),
    (key) => const AddComplaints(),
  ];

  @override
  goToAddComplaints() {
    currentIndex = 2;
    update();
  }

  goToProfile() {
    currentIndex = 0;
    update();
  }

  @override
  goToNotesPage() {
    Get.toNamed(AppRouts.notesPage);
  }

  @override
  goToShowComplaints() {
    Get.toNamed(AppRouts.showComplaints);
  }

  @override
  goToHomepage() {
    currentIndex = 1;
    update();
  }

  @override
  goToNotificationPage() {
    Get.toNamed(AppRouts.notificationPagInner);
  }
}
