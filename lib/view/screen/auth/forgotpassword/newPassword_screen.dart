import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../../../controller/auth_controller/forget_password_controller/rest_password_controller.dart';
import '../../../../core/constant/app_color.dart';
import '../../../../core/constant/app_images.dart';
import '../../../../core/function/validatore.dart';
import '../../../widget/auth/custem_textformfiled.dart';

class NewPasswordScreenScreen extends StatelessWidget {
  RestPasswordControllerImp controller = Get.put((RestPasswordControllerImp()));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backGroundColor2,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back(closeOverlays: true);
          },
          icon: Padding(
            padding: const EdgeInsets.only(top: 24),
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
            'Creat New Password'.tr,
            style: TextStyle(color: AppColor.backGroundColor),
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColor.backGroundColor2,
        titleTextStyle: const TextStyle(
          color: AppColor.chosenText,
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: controller.formState,
          child: Column(
            //mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 320,
                width: 420,
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 24,
                ),
                child: Lottie.asset(AppImage.forgetPassword3),
              ),
              Text(
                'Your New Password Must Be Diffrent \n     From Previously Used Password.'
                    .tr,
                style: TextStyle(
                  color: AppColor.chosenButten,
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
                  color: AppColor.backGroundColor,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  //mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const SizedBox(height: 40),
                    Padding(
                      padding: EdgeInsets.only(right: 240),
                      child: Text(
                        'New Password'.tr,
                        style: TextStyle(
                          color: AppColor.chosenText,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 10, 100, "password");
                        },
                        myController: controller.password,
                        textForm: 'password',
                        icon: Icons.lock,
                        hint: '*** *** ***',
                        keyboardType: TextInputType.emailAddress,
                        invisible: false,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Padding(
                      padding: EdgeInsets.only(right: 210),
                      child: Text(
                        'Confirm Password'.tr,
                        style: TextStyle(
                          color: AppColor.chosenText,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 10, 100, "password");
                        },
                        myController: controller.confirmPassword,
                        textForm: 'password'.tr,
                        icon: Icons.lock,
                        hint: '*** *** ***',
                        keyboardType: TextInputType.emailAddress,
                        invisible: false,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () {
                        controller.goToSucsessRestPassword();
                      },
                      child: Container(
                        margin: const EdgeInsets.only(
                          top: 10,
                          left: 230,
                          right: 20,
                        ),

                        //margin: EdgeInsets.symmetric(horizontal: 120),
                        decoration: BoxDecoration(
                          color: AppColor.chosenButten,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        //width: double.infinity,
                        height: 60,
                        child: Center(
                          child: Text(
                            'Save'.tr,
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
      ),
    );
  }
}
