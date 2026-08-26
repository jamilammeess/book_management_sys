// import 'dart:ui';
//
// import 'package:get/get.dart';
// import 'package:location/location.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// class StopModel {
//   String text;
//   StopModel({this.text = ''});
// }
//
// class LocationController extends GetxController {
//   var stops = <StopModel>[
//     StopModel(text: 'Neemuch RD. Gopalbari, Bari Sad'),
//     StopModel(text: ''),
//   ].obs;
//
//   var activeIndex = RxnInt();
//   var canAddMultipleStops = true.obs;
//
//   void addStop() {
//     stops.insert(stops.length - 1, StopModel(text: ''));
//   }
//
//   void removeStop(int index) {
//     if (index > 0 && index < stops.length - 1) {
//       stops.removeAt(index);
//     }
//   }
//
//   void updateText(int index, String value) {
//     if (index >= 0 && index < stops.length) {
//       stops[index].text = value;
//     }
//   }
//
//   Future<void> checkLocationAndNavigate() async {
//     final location = Location();
//
//     try {
//       bool serviceEnabled = await location.serviceEnabled();
//       if (!serviceEnabled) {
//         serviceEnabled = await location.requestService();
//         if (!serviceEnabled) return;
//       }
//
//       PermissionStatus permissionGranted = await location.hasPermission();
//
//       if (permissionGranted == PermissionStatus.deniedForever) {
//         await openAppSettings();
//         return;
//       }
//
//       permissionGranted = await location.requestPermission();
//
//       if (permissionGranted == PermissionStatus.granted) {
//         Get.toNamed('/order_tracking');
//       } else if (permissionGranted == PermissionStatus.deniedForever) {
//         await openAppSettings();
//       }
//     } catch (e) {
//       Get.snackbar('Error', e.toString(),
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: const Color(0xFFB00020),
//           colorText: const Color(0xFFFFFFFF));
//     }
//   }
//
//   void setActiveIndex(int index) {
//     activeIndex.value = index;
//   }
//
//   Future<void> openAppSettings() async {
//     final Uri uri = Uri.parse('app-settings:');
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri);
//     } else {
//       throw 'Could not open app settings';
//     }
//   }
// }
