import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/core/constant/app_routs.dart';
import '../../view/screen/borrower/borrower_home.dart';
import '../../view/screen/borrower/browse_books.dart';
import '../../view/screen/borrower/active_borrowing_requests.dart';
import '../../view/screen/borrower/borrower_profile.dart';

abstract class HomeController extends GetxController {
  goToPage(int index);

  goToAddComplaints();

  goToHomepage();

  goToNotificationPage();
}

class HomeControllerImp extends HomeController {
  int currentIndex = 0;

  @override
  goToPage(index) {
    currentIndex = index;
    update();
  }

  // صفحات التطبيق، كل صفحة تأخذ scaffoldKey
  List<Widget Function(GlobalKey<ScaffoldState>)> pages = [
    (key) => const BorrowerHome(),
    (key) => const BrowseBooks(),
    (key) => const ActiveBorrowingRequests(),
    (key) => const BorrowerProfile(),
  ];

  @override
  goToAddComplaints() {
    Get.toNamed(AppRouts.borrowingRequest);
    update();
  }

  @override
  goToHomepage() {
    currentIndex = 0;
    update();
  }

  @override
  goToNotificationPage() {
    Get.toNamed(AppRouts.notificationPagInner);
  }
}
