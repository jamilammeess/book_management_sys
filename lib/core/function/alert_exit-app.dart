import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

Future<bool> AlertExitApp() {
  Get.defaultDialog(
    title: "exit App",
    middleText: "Do you want exit from app",
    actions: [
      ElevatedButton(
        onPressed: () {
          exit(0);
        },
        child: const Text("yes"),
      ),
      ElevatedButton(
        onPressed: () {
          Get.back();
        },
        child: const Text("cancel"),
      ),
    ],
  );
  return Future.value(true);
}
