import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/auth_controller/register_controller.dart';
import '../../../core/constant/library_theme.dart';
import '../../../core/function/validatore.dart';
import '../../widget/auth/custem_textformfiled.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    RegisterControllerImp controller = Get.put((RegisterControllerImp()));
    return SafeArea(
      child: Scaffold(
        backgroundColor: LibraryTheme.cream,
        body: SingleChildScrollView(
          child: Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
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
                        "Create borrower account".tr,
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
                          "Enter your full name with email and chose a strong password"
                              .tr,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: LibraryTheme.navy,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 3, 100, "username");
                        },
                        myController: controller.f_name,
                        textForm: 'Enter your first name'.tr,
                        icon: Icons.person,
                        hint: 'First Name'.tr,
                        keyboardType: TextInputType.emailAddress,
                        invisible: false,
                      ),
                      CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 3, 100, "username");
                        },
                        myController: controller.l_name,
                        textForm: 'Enter your last name'.tr,
                        icon: Icons.person,
                        hint: 'Last Name'.tr,
                        keyboardType: TextInputType.emailAddress,
                        invisible: false,
                      ),
                      CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 10, 100, "email");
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
                          return ValidInput(val!, 10, 12, "national_number");
                        },
                        myController: controller.national_number,
                        textForm: 'Enter your National Number'.tr,
                        icon: Icons.confirmation_number_outlined,
                        hint: '120 *** *** **',
                        keyboardType: TextInputType.emailAddress,
                        invisible: false,
                      ),
                      CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 5, 100, "password");
                        },
                        myController: controller.password,
                        textForm: 'password'.tr,
                        icon: Icons.lock_person_outlined,
                        hint: '**** **** **** ',
                        keyboardType: TextInputType.text,
                        invisible: true,
                      ),
                      CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 5, 100, "password");
                        },
                        myController: controller.password_confirmation,
                        textForm: 'Confirm Your Password'.tr,
                        icon: Icons.lock_person_outlined,
                        hint: '**** **** **** ',
                        keyboardType: TextInputType.text,
                        invisible: true,
                      ),
                      const SizedBox(height: 10),
                      Column(
                        children: [
                          InkWell(
                            onTap: () {
                              // controllerMain.pagePlusOne();
                              controller.signup();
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
                                  "Sign Up".tr,
                                  style: TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 50),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
