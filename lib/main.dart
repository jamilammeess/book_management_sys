import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:government_complaints/core/loclization/changelocal.dart';

import 'bindings/initialBindings.dart';
import 'core/class/firebase_api.dart';
import 'core/constant/app_color.dart';
import 'core/loclization/transilation.dart';
import 'core/services/services.dart';
import 'core/services/theam_services.dart';
import 'routs.dart';

/// Top-level background handler
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(); // ضروري
  log('Handling a background message: ${message.messageId}');
  // هنا يمكن تسجيل أي شيء تريد فقط بدون GetX أو context
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تسجيل الخدمات
  await initserv();

  // تهيئة Firebase
  await Firebase.initializeApp();

  // تسجيل background handler قبل أي استخدام لـ FirebaseMessaging
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // تهيئة notifications في foreground
  await FirebaseApi().initNotifications();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    LocaleController controller = Get.put(LocaleController());
    return GetMaterialApp(
      translations: MyTransilation(),
      // كلاس الترجمة الخاص بك
      locale: controller.language,
      // اللغة المحددة من LocaleController

      // --- أضف هذا الجزء هنا بالضبط لحل المشكلة ---
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // -------------------------------------------
      supportedLocales: const [Locale("ar"), Locale("en")],

      fallbackLocale: const Locale("ar"),
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: AppColor.primaryLight,
        scaffoldBackgroundColor: AppColor.backgroundLight,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: AppColor.textLight),
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: AppColor.primaryDark,
        scaffoldBackgroundColor: AppColor.backgroundDark,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: AppColor.textDark),
        ),
      ),
      themeMode: ThemeService().theme,
      // يتبع إعدادات الجهاز تلقائياً
      initialBinding: InitialBindings(),
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      getPages: routs,
    );
  }
}
