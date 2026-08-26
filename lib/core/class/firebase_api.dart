
import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

import 'package:government_complaints/core/constant/app_key.dart';
import 'package:government_complaints/core/constant/app_routs.dart';

import '../services/services.dart';

class FirebaseApi {
  final firebaseMessaging = FirebaseMessaging.instance;

  MyServices myServices = Get.find();

  Future<void> initNotifications() async {
    await firebaseMessaging.requestPermission();
    final fCMToken = await firebaseMessaging.getToken();
    log('Token: $fCMToken');
    myServices.sharedprefranec.setString(AppKey.fcmToken, fCMToken!);
    initPushNotNotification();
  }

  handleMessage(RemoteMessage? message) {
    if (message == null) {
      return;
    }
    Get.toNamed(AppRouts.notificationPage,arguments: {'message' : message});
  }

  Future<void> initPushNotNotification() async {
    FirebaseMessaging.instance.getInitialMessage().then(handleMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);
    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
  }

  Future<void> handleBackgroundMessage(RemoteMessage message) async {
    log("Title: ${message.notification?.title}");
    log("Body: ${message.notification?.body}");
    log("Payload: ${message.data}");
  }
}
