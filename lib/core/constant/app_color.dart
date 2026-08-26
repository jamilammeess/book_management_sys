import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppColor {
  static const Color text = Color(0XFFD2D4D8);
  static const Color text1 = Colors.blueGrey;
  static const Color chosenText = Colors.white;
  static const Color chosenButten = Color(0XFF313131);
  static const Color butten = Colors.blueAccent;
  static const Color borderTextForm = Color(0XFFC18F7A);
  static const Color hintLTextForm = Colors.blueGrey;
  static const Color black = Colors.black;

  // static const Color backGroundColor = Color(0xffA47355);
  // static const Color backGroundColor2 = Color(0xffF1DED3);

  // --- الألوان الأساسية للوضع الفاتح (Light) ---
  static const Color primaryLight = Color(0xffA47355);
  static const Color backgroundLight = Color(0xffF1DED3);
  static const Color textLight = Color(0XFF313131);
  static const Color cardLight = Colors.white;

  // --- الألوان الأساسية للوضع الداكن (Dark) ---
  static const Color primaryDark = Color(
    0xff5D4037,
  ); // بني غامق يتناسب مع هويتك
  static const Color backgroundDark = Color(0xff343030);
  static const Color textDark = Color(0XFFD2D4D8);
  static const Color cardDark = Color(0xff1E1E1E);

  // --- الدوال الذكية (تستخدمها في الواجهات بدلاً من الثوابت) ---
  static Color get backGroundColor =>
      Get.isDarkMode ? primaryDark : primaryLight;

  static Color get backGroundColor2 =>
      Get.isDarkMode ? backgroundDark : backgroundLight;

  static Color get white => Get.isDarkMode ? cardDark : cardLight;

  static Color get mainText => Get.isDarkMode ? textDark : textLight;

  // ألوان الحقول (TextFormFields)
  static Color get borderField =>
      Get.isDarkMode ? Color(0XFF8D6E63) : Color(0XFFC18F7A);

  static Color get hintField => Get.isDarkMode ? Colors.grey : Colors.blueGrey;

  // ألوان ثابتة (تبقى كما هي في المودين)
  static const Color grey = Colors.grey;

  // static const Color red = Colors.red;
  // static const Color butten = Colors.blueAccent;

  ///////////////////////////****///////////////////////////////
  //------------------------------------------home---------------
  static const Color green = Colors.green;
  static const Color red = Colors.red;
  static const Color darkpurbel = Colors.deepPurple;
  static const Color bluegrey = Colors.blueGrey;

  // static const Color white = Colors.white;

  //---------------------------profile-------------------------
  static const Color mainTextProfile = Color(0XFF5C2E1B);
  static const Color profileText = Color(0XFFA1A1A1);
  static const Color verified = Color(0XFF0EC600);
  static const Color general = Color(0XFFEFD4BB);
  static const Color privacy = Colors.purpleAccent;
  static const Color favorite = Color(0XFFFF8984);
  static const Color wallet = Color(0XFFC25452);
  static const Color insideTextFile = Color(0XFF737373);
  static const Color insideFile = Color(0XFFF1F1F1);
  static const Color profileButten = Color(0XFFB98068);

  //-------------------------------search---------------------------------
  static const Color searchPar = Color(0XFFEAEAEA);
  static const Color searchCancel = Color(0XFFF91616);
  static const Color searchRowButten = Color(0XFF9F9F9F);
  static const Color searchHistory = Color(0XFFB97F67);
  static const Color openTime = Colors.green;
  static const Color closedTime = Colors.red;

  //------------------------------settings----------------------------------
  static const Color settingsTitel = Color(0XFFB97F67);
  static const Color settingsSupTitel = Color(0XFFA3A3A3);
  static const Color settingsContainer = Color(0XFFF0F0F0);
  static const Color settingsText = Color(0XFF5D5D5D);

  //-------------------------------------------settings statistics---------------------------------
  //---------------------------------------DIGITAL---------------
  //----------------------REGISTRATION
  static const Color statisticsRegistrationContainer = Color(0XFFE7EBF6);
  static const Color statisticsRegistrationSmallContainer = Color(0XFFD0D9FD);
  static const Color statisticsRegistrationNumber = Color(0XFF4D73D6);

  //-----------------------main color
  static const Color statisticsMainText = Color(0XFF4A4B5E);
  static const Color statisticsDate = Color(0XFF8D8FA3);

  //------------------------------FEEDBACK
  static const Color statisticsFeedBackContainer = Color(0XFFFAF1EA);
  static const Color statisticsFeedBackSmallContainer = Color(0XFFFBE7D8);
  static const Color statisticsFeedBackNumber = Color(0XFFE9AF79);

  //---------------------------FAVORITE
  static const Color statisticsFavoriteContainer = Color(0XFFFAEBEA);
  static const Color statisticsFavoriteSmallContainer = Color(0XFFFCDCDA);
  static const Color statisticsFavoriteNumber = Color(0XFFEA7F6B);

  //-----------------------SCHEMES
  static const Color statisticSchemeContainer = Color(0XFFF5F5F5);
  static const Color statisticSchemeTitle = Color(0XFF4D4F5C);
  static const Color statisticSchemeSubTitle = Color(0XFFA1A2AB);
  static const Color statisticSchemeFood = Color(0XFF1495CF);
  static const Color statisticSchemeDrink = Color(0XFFF88D19);
  static const Color statisticSchemeAccessory = Color(0XFF60B246);

  //---------------------Final
  static const Color statisticFinalSectionDate = Color(0XFFA6A7AD);
  static const Color statisticFinalSectionMainText = Color(0XFF4D4F5C);
  static const Color statisticFinalSectionText1 = Color(0XFF4AD991);
  static const Color statisticFinalSectionText2 = Color(0XFFA3A1FB);
  static const Color statisticFinalSectionText3 = Color(0XFFFF72B5);
  static const Color statisticFinalSectionText4 = Color(0XFFFFCAB3);

  //---------------------*************------------------------------------
  static const Color title = Color(0xff66270e);
  static const Color a = Color(0xff8d6c5f);
  static const Color b = Color(0xffb97f67);
  // static const Color grey = Color(0xff8f8f8f);
}
