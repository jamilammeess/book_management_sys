import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddMultiImageController extends GetxController {
  List<String> list = [];

  int get length => list.length;

  // دالة واحدة شاملة لكل شيء
  pickFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.custom,
      // هنا نحدد كل الأنواع التي نريدها (صور + ملفات)
      allowedExtensions: ['jpg', 'png', 'jpeg', 'pdf', 'doc', 'docx'],
    );

    if (result != null) {
      // إضافة المسارات المختارة للقائمة
      list.addAll(result.paths.whereType<String>());
      update();

      Get.snackbar(
        "تم",
        "تمت إضافة المرفقات بنجاح",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } else {
      Get.snackbar(
        "تنبيه",
        "لم يتم اختيار أي ملف",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
    }
  }

  removePath(String item) {
    list.remove(item);
    update();
  }
}
