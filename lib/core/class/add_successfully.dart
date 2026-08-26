import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

void showCustomDialogDone(String mesaage) {
  Get.defaultDialog(
    title: "Add successfully",
    //middleText: mesaage,
    barrierDismissible: true,
    titlePadding: const EdgeInsets.all(20),
    contentPadding: const EdgeInsets.all(20),
    radius: 20.0,
    backgroundColor: const Color(0xffededed),
    titleStyle: const TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Color(0xff66270e),
    ),
    middleTextStyle: const TextStyle(
      fontSize: 18,
      color: Color(0xff967658),
    ),
    content: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // You can add an image or icon here
        // Image.asset('assets/images/warning_icon.png'),
        Icon(
          Icons.done,
          color: Colors.red,
          size: 48,
        ),

        // Image.asset(
        //   'assets/gif/warningwithoutloop.gif',
        //   height: 100,
        // ),
        const SizedBox(height: 10),
        Text(
          mesaage,
          style: TextStyle(
            fontSize: 18,
            color: Color(0xff967658),
          ),
        ),
      ],
    ),
    textConfirm: "Try Again",
    confirmTextColor: Colors.white,
    onConfirm: () {
      // Define your action for the confirm button
      Get.back(); // Dismiss the dialog
    },
    buttonColor: const Color(0xffb88067), // Customize button color
  );
}
