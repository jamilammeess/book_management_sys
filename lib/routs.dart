import 'package:get/get.dart';
import 'package:government_complaints/bindings/borrower/borrower_bindings.dart';
import 'package:government_complaints/view/screen/auth/forgotpassword/forgotpassword_screen.dart';
import 'package:government_complaints/view/screen/auth/forgotpassword/newPassword_screen.dart';
import 'package:government_complaints/view/screen/auth/forgotpassword/verifyEmail_screen.dart';
import 'package:government_complaints/view/screen/auth/onboarding_screen.dart';
import 'package:government_complaints/view/screen/auth/sucsess_registration.dart';
import 'package:government_complaints/view/screen/auth/verify_registe_screen.dart';
import 'package:government_complaints/view/screen/home/home.dart';

import 'core/constant/app_routs.dart';
import 'core/middelware/my_middelware.dart';
import 'view/screen/borrower/browse_books.dart';
import 'view/screen/borrower/favorites.dart';
import 'view/screen/borrower/borrowing_request.dart';
import 'view/screen/borrower/active_borrowing_requests.dart';
import 'view/screen/borrower/borrowing_history.dart';
import 'view/screen/borrower/borrower_notifications.dart';
import 'view/screen/borrower/borrower_profile.dart';
import 'view/screen/borrower/book_details.dart';

List<GetPage<dynamic>> routs = [
  GetPage(
    name: "/",
    page: () => const OnBoardingScreen(),
    middlewares: [MyMiddelware()],
  ),
  GetPage(
    name: AppRouts.onboardingScreen,
    page: () => const OnBoardingScreen(),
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
  GetPage(
    name: AppRouts.homePage,
    page: () => HomePage(),
    binding: BorrowerHomeBinding(),
  ),
  GetPage(
    name: AppRouts.browseBooks,
    page: () => const BrowseBooks(),
    binding: BrowseBooksBinding(),
  ),
  GetPage(
    name: AppRouts.bookDetails,
    page: () => const BookDetails(),
    binding: BookDetailsBinding(),
  ),
  GetPage(
    name: AppRouts.favorites,
    page: () => const Favorites(),
    binding: FavoritesBinding(),
  ),
  GetPage(
    name: AppRouts.borrowingRequest,
    page: () => const BorrowingRequest(),
    binding: BorrowingRequestBinding(),
  ),
  GetPage(
    name: AppRouts.activeBorrowingRequests,
    page: () => const ActiveBorrowingRequests(),
    binding: ActiveBorrowingRequestsBinding(),
  ),
  GetPage(
    name: AppRouts.borrowingHistory,
    page: () => const BorrowingHistory(),
    binding: BorrowingHistoryBinding(),
  ),
  GetPage(
    name: AppRouts.borrowerProfile,
    page: () => const BorrowerProfile(),
    binding: BorrowerProfileBinding(),
  ),
  GetPage(
    name: AppRouts.notificationPage,
    page: () => const BorrowerNotifications(),
    binding: BorrowerNotificationsBinding(),
  ),
  GetPage(
    name: AppRouts.notificationPagInner,
    page: () => const BorrowerNotifications(),
    binding: BorrowerNotificationsBinding(),
  ),
  //-----------------------notes page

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
