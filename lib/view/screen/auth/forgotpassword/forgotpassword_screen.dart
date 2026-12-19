import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/view/widget/auth/custem_textformfiled.dart';
import 'package:lottie/lottie.dart';

import '../../../../controller/auth_controller/forget_password_controller/forget_password_controller.dart';
import '../../../../core/constant/library_theme.dart';
import '../../../../core/constant/app_images.dart';
import '../../../../core/function/validatore.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgetPasswordControllerImp controller = Get.put(
    (ForgetPasswordControllerImp()),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LibraryTheme.cream,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Padding(
            padding: EdgeInsets.only(top: 24),
            child: Icon(
              Icons.arrow_back_ios_new,
              color: Colors.grey.shade500,
              size: 20,
            ),
          ),
        ),
        title: Padding(
          padding: EdgeInsets.only(top: 24),
          child: Text(
            'Forgot password'.tr,
            style: const TextStyle(color: LibraryTheme.navy),
          ),
        ),
        centerTitle: true,
        backgroundColor: LibraryTheme.cream,
        titleTextStyle: const TextStyle(
          color: LibraryTheme.navy,
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 320,
              width: 420,
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 24),
              child: Lottie.asset(AppImage.forgetPassword1),
            ),
            Text(
              'Please Enter Tour Email Address To \n       Receive a Verification Code'
                  .tr,
              style: TextStyle(
                color: LibraryTheme.blue,
                fontSize: 17,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              height: 382,
              width: double.infinity,
              //color: Colors.white,
              decoration: BoxDecoration(
                color: LibraryTheme.navy,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                //mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const SizedBox(height: 80),
                  Padding(
                    padding: EdgeInsets.only(right: 50),
                    child: Text(
                      'Enter your email address'.tr,
                      style: TextStyle(
                        color: LibraryTheme.navy,
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Form(
                    key: controller.formState,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 10, 100, "email");
                        },
                        myController: controller.identifier,
                        textForm: 'Email address'.tr,
                        icon: Icons.email_outlined,
                        hint: 'Eg nameEmail@emailkamu.com',
                        keyboardType: TextInputType.emailAddress,
                        invisible: false,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      controller.goToVaryfacation();
                    },
                    child: Container(
                      margin: const EdgeInsets.only(
                        top: 10,
                        left: 230,
                        right: 20,
                      ),

                      //margin: EdgeInsets.symmetric(horizontal: 120),
                      decoration: BoxDecoration(
                        color: LibraryTheme.blue,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      //width: double.infinity,
                      height: 60,
                      child: const Center(
                        child: Text(
                          'Send',
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
