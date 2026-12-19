import 'package:flutter/cupertino.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

abstract class OnboardingScreenController extends GetxController {
  // connectWithGoogle();
  onChanged(int index);
  goToRegister();
  pagePlusOne();
}

class OnboardingScreenControllerImp extends OnboardingScreenController {
  late PageController pageController;
  int currentPage = 0;
  // final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  // final GoogleSignIn _googleSignIn = GoogleSignIn();
  // @override
  // Future<void> connectWithGoogle() async {
  //   GoogleSignInAccount? googleSignInAccount = await _googleSignIn.signIn();
  //   GoogleSignInAuthentication googleSignInAuthentication =
  //       await googleSignInAccount!.authentication;
  // }

  @override
  onChanged(index) {
    currentPage = index;
    update();
  }

  @override
  pagePlusOne() {
    currentPage++;
    pageController.animateToPage(
      currentPage,
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeInOut,
    );
  }

  @override
  goToRegister() {
    currentPage++;
    pageController.animateToPage(
      currentPage,
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeInOut,
    );
  }

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }
}
