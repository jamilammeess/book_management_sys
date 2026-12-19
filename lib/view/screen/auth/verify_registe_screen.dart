import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

import '../../../controller/auth_controller/onboardin_screen_controller.dart';
import '../../../controller/auth_controller/verify_register_controller.dart';
import '../../../core/constant/library_theme.dart';

class VerifyRegister extends StatefulWidget {
  @override
  State<VerifyRegister> createState() => _VerifyRegisterState();
}

class _VerifyRegisterState extends State<VerifyRegister> {
  VerifyRegisterControllerImp controller = Get.put(
    (VerifyRegisterControllerImp()),
  );
  OnboardingScreenControllerImp controller2 = Get.put(
    (OnboardingScreenControllerImp()),
  );
  OtpFieldController otpController = OtpFieldController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LibraryTheme.cream,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                //mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: 30,
                    height: 6,
                    decoration: BoxDecoration(
                      color: LibraryTheme.border,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const SizedBox(width: 40),
                  Text(
                    "Pin Code".tr,
                    style: TextStyle(
                      color: LibraryTheme.navy,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      'Enter the code that you received in your email.'.tr,
                      style: TextStyle(
                        color: LibraryTheme.ink,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 70),
                  Padding(
                    padding: EdgeInsets.only(right: 250),
                    child: Padding(
                      padding: EdgeInsets.only(left: 5),
                      child: Text(
                        'Enter Code'.tr,
                        style: TextStyle(
                          color: LibraryTheme.navy,
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        ),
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
                          borderColor: LibraryTheme.border,
                          backgroundColor: LibraryTheme.surface,
                        ),
                        outlineBorderRadius: 20,
                        style: const TextStyle(
                          fontSize: 20,
                          color: LibraryTheme.navy,
                        ),
                        onChanged: (pin) {
                          print("Changed: " + pin);
                        },
                        onCompleted: (verifyCode) {
                          controller.goToSucsessRegister(verifyCode);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
