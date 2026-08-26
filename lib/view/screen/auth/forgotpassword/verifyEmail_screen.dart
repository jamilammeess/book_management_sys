import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

import '../../../../controller/auth_controller/forget_password_controller/veryfi_rest_password_controller.dart';
import '../../../../core/constant/app_color.dart';
import '../../../../core/constant/app_images.dart';

class VerifyYourEmailScreen extends StatefulWidget {
  @override
  State<VerifyYourEmailScreen> createState() => _VerifyYourEmailScreenState();
}

class _VerifyYourEmailScreenState extends State<VerifyYourEmailScreen> {
  VerifyRestPasswordControllerImp controller = Get.put(
    (VerifyRestPasswordControllerImp()),
  );
  OtpFieldController otpController = OtpFieldController();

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
            padding: EdgeInsets.only(top: 24),
            child: Icon(
              Icons.arrow_back_ios_new,
              color: AppColor.backGroundColor,
              size: 20,
            ),
          ),
        ),
        title: Padding(
          padding: EdgeInsets.only(top: 24),
          child: Text(
            'Verify Your Email'.tr,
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
        child: SingleChildScrollView(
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
                child: Lottie.asset(AppImage.forgetPassword2),
              ),
              Text(
                'Please Enter The Six Digit Code \n           Sent To Your Email.'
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
                    const SizedBox(height: 80),
                    Padding(
                      padding: EdgeInsets.only(right: 250),
                      child: Text(
                        'Enter Code'.tr,
                        style: TextStyle(
                          color: AppColor.chosenText,
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Center(
                        child: OTPTextField(
                          controller: otpController,
                          length: 4,
                          width: MediaQuery.of(context).size.width,
                          textFieldAlignment: MainAxisAlignment.spaceBetween,
                          fieldWidth: 50,
                          fieldStyle: FieldStyle.box,
                          otpFieldStyle: OtpFieldStyle(
                            borderColor: AppColor.white,
                            backgroundColor: AppColor.white,
                          ),
                          outlineBorderRadius: 20,
                          style: const TextStyle(
                            fontSize: 20,
                            color: AppColor.chosenButten,
                          ),
                          onChanged: (pin) {
                            print("Changed: " + pin);
                          },
                          onCompleted: (verifyCode) {
                            controller.checkCode(verifyCode);
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () {
                        // controller.checkCode(verifyCode);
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
                            'Verify'.tr,
                            style: TextStyle(
                              color: AppColor.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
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
