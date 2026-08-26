// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
//
// import '../../controller/image_pickers-controller.dart';
//
// bottomSheetFunction(ImagePickerController controller) => Get.bottomSheet(
//       BottomSheet(
//         onClosing: () => null,
//         builder: (context) => Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//                 margin: const EdgeInsets.only(top: 8),
//                 width: 32,
//                 height: 6,
//                 decoration: const BoxDecoration(
//                     color: Colors.grey,
//                     borderRadius: BorderRadius.all(Radius.circular(50)))),
//             ListTile(
//               title: const Text(
//                 "Camera",
//                 style: TextStyle(
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               leading: const Icon(Icons.camera),
//               onTap: () {
//                 Get.back();
//                 controller.getImage(ImageSource.camera);
//               },
//             ),
//             ListTile(
//               title: const Text(
//                 "Gallery",
//                 style: TextStyle(
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               leading: const Icon(Icons.image),
//               onTap: () {
//                 Get.back();
//                 controller.getImage(ImageSource.gallery);
//               },
//             ),
//           ],
//         ),
//         shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(20),
//             topRight: Radius.circular(20),
//           ),
//         ),
//       ),
//     );
