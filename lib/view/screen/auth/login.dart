import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/auth_controller/login_controller.dart';
import '../../../core/constant/library_theme.dart';
import '../../../core/function/validatore.dart';
import '../../widget/auth/custem_textformfiled.dart';

class Login extends GetView<LoginControllerImp> {
  const Login({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    LoginControllerImp controller = Get.put((LoginControllerImp()));

    return Scaffold(
      backgroundColor: LibraryTheme.cream,
      body: SingleChildScrollView(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: LibraryTheme.pagePadding,
                  vertical: 12,
                ),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Form(
                  key: controller.formState,
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Center(
                        child: Container(
                          width: 30,
                          height: 6,
                          decoration: BoxDecoration(
                            color: LibraryTheme.border,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Borrower Login".tr,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: LibraryTheme.navy,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30),
                        child: Text(
                          "Enter your email with password.".tr,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: LibraryTheme.blue,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 2, 100, "email");
                        },
                        myController: controller.identifier,
                        textForm: 'Email address or phone Number'.tr,
                        icon: Icons.email_outlined,
                        hint: '+963 9** *** ***',
                        keyboardType: TextInputType.emailAddress,
                        invisible: false,
                      ),
                      CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 2, 100, "");
                        },
                        myController: controller.password,
                        textForm: 'password'.tr,
                        icon: Icons.lock_person_outlined,
                        hint: '**** **** **** ',
                        keyboardType: TextInputType.text,
                        invisible: true,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: () {
                              controller.gotoForgetPassword();
                            },
                            child: Text(
                              "Forget Password?          ".tr,
                              style: TextStyle(
                                color: LibraryTheme.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),
                      Column(
                        children: [
                          InkWell(
                            onTap: () {
                              controller.login();
                            },
                            child: Container(
                              width: 200,
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: LibraryTheme.navy,
                              ),
                              child: Center(
                                child: Text(
                                  "Login".tr,
                                  style: TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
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
        }),
      ),
    );
  }
}
