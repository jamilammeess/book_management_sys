import 'package:get/get.dart';
import 'package:government_complaints/view/screen/auth/forgotpassword/forgotpassword_screen.dart';
import 'package:government_complaints/view/screen/auth/forgotpassword/newPassword_screen.dart';
import 'package:government_complaints/view/screen/auth/forgotpassword/verifyEmail_screen.dart';
import 'package:government_complaints/view/screen/auth/onboarding_screen.dart';
import 'package:government_complaints/view/screen/auth/sucsess_registration.dart';
import 'package:government_complaints/view/screen/auth/verify_registe_screen.dart';
import 'package:government_complaints/view/screen/complaints/add_complaints.dart';
import 'package:government_complaints/view/screen/complaints/edit_complaints.dart';
import 'package:government_complaints/view/screen/complaints/show_complaints.dart';
import 'package:government_complaints/view/screen/home/home.dart';
import 'package:government_complaints/view/screen/notes/notes.dart';
import 'package:government_complaints/view/screen/notification.dart';
import 'package:government_complaints/view/widget/notification_page.dart';

import 'core/constant/app_routs.dart';
import 'core/middelware/my_middelware.dart';

List<GetPage<dynamic>> routs = [
  GetPage(
    name: "/",
    page: () => const OnBoardingScreen(),
    middlewares: [MyMiddelware()],
  ),
  GetPage(name: AppRouts.verifyRegister, page: () => VerifyRegister()),
  GetPage(
    name: AppRouts.sucsessRegister,
    page: () => const SucsessRegistration(),
  ),
  GetPage(
    name: AppRouts.forgetPasswordScreen,
    page: () => ForgotPasswordScreen(),
  ),
  GetPage(
    name: AppRouts.veryfiForgetPassword,
    page: () => VerifyYourEmailScreen(),
  ),
  GetPage(name: AppRouts.newPassword, page: () => NewPasswordScreenScreen()),
  // ///////////////////////////home_page////////////////////
  GetPage(name: AppRouts.homePage, page: () => HomePage()),
  GetPage(name: AppRouts.addComplaints, page: () => const AddComplaints()),
  GetPage(name: AppRouts.editeComplaints, page: () => const EditeComplaints()),
  GetPage(
    name: AppRouts.showComplaints,
    page: () => const ShowComplaintsPage(),
  ),
  //------------------------------notification
  GetPage(
    name: AppRouts.notificationPage,
    page: () => NotificationPage(message: Get.arguments['message'] ?? ""),
  ),
  GetPage(
    name: AppRouts.notificationPagInner,
    page: () => const NotificationPageInner(),
  ),
  //-----------------------notes page
  GetPage(name: AppRouts.notesPage, page: () => ComplaintsNotesPage()),

  // GetPage(
  //   name: AppRouts.homePage,
  //   page: () => const Home(),
  // ),
  // GetPage(
  //   name: AppRouts.homePageScreen,
  //   page: () => const HomePage(),
  //   //-----------------------------------company_services-----------
  // ),
  // GetPage(
  //   name: AppRouts.homePageScreenCompany,
  //   page: () => const HomeServicesCompany(),
  // ),
  // //-------------------------Bookings_services------------------------
  // GetPage(
  //   name: AppRouts.homeServices,
  //   page: () => const HomeServices(),
  // ),
  // GetPage(
  //   name: AppRouts.officeServices,
  //   page: () => const OfficeServices(),
  // ),
  // GetPage(
  //   name: AppRouts.bulldingsServices,
  //   page: () => const BulldingsServices(),
  // ),
  // GetPage(
  //   name: AppRouts.carsServices,
  //   page: () => const CareServices(),
  // ),
  //-----------------------------------------map-----------------
  // GetPage(
  //   name: AppRouts.orderMap,
  //   page: () => const OrderTrackingPage(),
  // ),
  // GetPage(
  //   name: AppRouts.welcomeMap,
  //   page: () => const WelcomeScreen(),
  // ),
  // GetPage(name: AppRouts.welcomeMap, page: () => const WelcomeScreen()),
  // GetPage(name: AppRouts.orderMap, page: () => const OrderTrackingPage()),
  // GetPage(name: homeServices, page: () => const HomeServicesPage()),
];
