// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../providers/location_provider.dart';
//
// class WelcomeScreen extends StatelessWidget {
//   const WelcomeScreen({super.key});
//
//   static const double figmaWidth = 428;
//   static const double figmaHeight = 926;
//
//   @override
//   Widget build(BuildContext context) {
//     final LocationController controller = Get.find<LocationController>();
//
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     double w(double value) => (value / figmaWidth) * screenWidth;
//     double h(double value) => (value / figmaHeight) * screenHeight;
//
//     return Scaffold(
//       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//       body: SafeArea(
//         child: Column(
//           children: [
//             SizedBox(height: h(119.67)),
//             SizedBox(
//               width: w(278.53),
//               height: h(278.93),
//               child: Image.asset(
//                 'assets/images/Group 11246.png',
//                 fit: BoxFit.contain,
//               ),
//             ),
//             SizedBox(height: h(450 - 119.67 - 278.93)),
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: w(10)),
//               child: SizedBox(
//                 width: w(314),
//                 child: Text(
//                   "Don't worry your data is private",
//                   style: TextStyle(
//                     fontSize: w(20),
//                     fontWeight: FontWeight.w500,
//                     fontFamily: 'Poppins',
//                     color: Theme.of(context).focusColor,
//                     height: 1.0,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//               ),
//             ),
//             const Spacer(),
//             Padding(
//               padding: EdgeInsets.symmetric(
//                 horizontal: w(39),
//                 vertical: h(30),
//               ),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: h(55),
//                 child: ElevatedButton(
//                   onPressed: controller.checkLocationAndNavigate,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Theme.of(context).primaryColor,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(50),
//                     ),
//                   ),
//                   child: Text(
//                     'Allow Location',
//                     style: TextStyle(
//                       fontSize: w(18),
//                       fontWeight: FontWeight.w500,
//                       fontFamily: 'Poppins',
//                       color: Theme.of(context).scaffoldBackgroundColor,
//                       height: 1.0,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
