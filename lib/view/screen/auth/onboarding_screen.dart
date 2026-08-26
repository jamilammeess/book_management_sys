import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:government_complaints/view/screen/auth/register.dart';
import 'package:government_complaints/view/screen/auth/sucsess_registration.dart';
import 'package:government_complaints/view/screen/auth/verify_registe_screen.dart';

import '../../../controller/auth_controller/onboardin_screen_controller.dart';
import '../../../core/constant/app_color.dart';
import '../../../core/constant/app_images.dart';
import '../../../core/function/alert_exit-app.dart';
import 'login.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({Key? key}) : super(key: key);

  @override
  _OnBoardingScreenState createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  OnboardingScreenControllerImp controller =
      Get.put((OnboardingScreenControllerImp()));
  void showRegister() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(50),
            topRight: Radius.circular(50),
          ),
          child: Material(
            color: const Color(0xFF95542C),
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.6,
              child: PageView(
                controller: controller.pageController,
                physics: NeverScrollableScrollPhysics(),
                // reverse: true,
                onPageChanged: (value) {
                  controller.onChanged(value);
                },
                children: [
                  const Register(),
                  VerifyRegister(),
                  const SucsessRegistration(),
                ],
              ),
            ),
          ),
        );
      },
    ).whenComplete(() {
      // هذا ينفّذ مباشرة عند إغلاق الـ BottomSheet
      print("تم إغلاق الـ BottomSheet");
      setState(() {
        imageWidth = 350;
        imageHeight = 350;
      });
    });
  }

  void showLogin() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(50),
            topRight: Radius.circular(50),
          ),
          child: Container(
            color: Colors.blueGrey,
            height: MediaQuery.of(context).size.height * 0.6,
            child: Login(),
          ),
        );
      },
    ).whenComplete(() {
      print("تم إغلاق الـ BottomSheet");
      setState(() {
        imageWidth = 350;
        imageHeight = 350;
      });
    });
  }

  double imageWidth = 350;
  double imageHeight = 350;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1DED3),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: SingleChildScrollView(
          child: WillPopScope(
            onWillPop: AlertExitApp,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "CitizenApp",
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 50,
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.only(top: 30),
                  width: imageWidth,
                  height: imageHeight,
                  decoration: const BoxDecoration(
                      borderRadius:
                          BorderRadius.only(bottomLeft: Radius.circular(60))),
                  child: Image.asset(
                    AppImage.logoLogin,
                    fit: BoxFit.fill,
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                  child: Text(
                    'An online platform that allows citizens to easily and transparently lodge and followed up on government complains.',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 17,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(
                          () {
                            showRegister();
                            setState(() {
                              imageHeight = 200;
                              imageWidth = 200;
                            });
                          },
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFC67C4E),
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: const Color(0xffb97f60)),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 30),
                          child: Text(
                            'Register',
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    GestureDetector(
                      onTap: () {
                        setState(
                          () {
                            showLogin();
                            setState(
                              () {
                                setState(() {
                                  imageHeight = 200;
                                  imageWidth = 200;
                                });
                              },
                            );
                          },
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFC67C4E),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 30),
                          child: Text(
                            'Log In',
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
