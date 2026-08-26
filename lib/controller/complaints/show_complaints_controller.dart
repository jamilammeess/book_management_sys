import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/core/constant/app_routs.dart';
import 'package:http/http.dart' as http;
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

import '../../core/class/statuse_request.dart';
import '../../core/constant/app_key.dart';
import '../../core/services/services.dart';
import '../../data/data_source/remot/compalints/add_complaints/show_complaints_data.dart';

abstract class ShowComplaints extends GetxController {
  void showComplaints();

  void findComplaints(int id);

  void editComplaints();
}

class ShowComplaintsImp extends ShowComplaints {
  // --- المتغيرات ---
  List<Map<String, dynamic>> allComplaintsForCitizen = [];
  Map<String, dynamic>? selectedComplaint;
  List<Map<String, dynamic>> selectedFiles = [];
  List<Map<String, dynamic>> selectedNote = [];

  StatusRequest statusRequest = StatusRequest.none;
  MyServices myServices = Get.find();
  ShowComplaintsData showComplaintsData = Get.find();

  late int citizenId;

  String? token;
  RxBool isLoading = false.obs;
  RxString errMessage = "".obs;

  // --- دورة حياة الكنترولر ---

  @override
  void onInit() {
    token = myServices.sharedprefranec.getString(AppKey.token) ?? "";
    citizenId = myServices.sharedprefranec.getInt(AppKey.userId) ?? 0;
    showComplaints(); // جلب البيانات عند التشغيل
    super.onInit();
  }

  @override
  void onClose() {
    // حذف المحتوى فور انتهاء عمل الكنترولر (تصفير الذاكرة)
    allComplaintsForCitizen.clear();
    selectedFiles.clear();
    selectedNote.clear();
    selectedComplaint = null;
    print("ShowComplaintsImp: المحتوى حُذف والذاكرة أصبحت نظيفة");
    super.onClose();
  }

  // --- العمليات الأساسية ---

  @override
  void showComplaints() async {
    // تصفير القائمة قبل التحميل الجديد لمنع تداخل البيانات
    allComplaintsForCitizen.clear();
    isLoading(true);
    statusRequest = StatusRequest.loading;
    update();

    try {
      // إرسال الحالة "new" للسيرفر
      var response = await showComplaintsData.showComplaints(citizenId);

      if (response is Map<String, dynamic> && response['status'] == 'success') {
        if (response['complaints'] != null) {
          var complaintsData = response['complaints'] as List;
          allComplaintsForCitizen = complaintsData
              .map((e) => e as Map<String, dynamic>)
              .toList();
          statusRequest = StatusRequest.success;
        } else {
          statusRequest = StatusRequest.failure;
          errMessage.value = "لا توجد شكاوى حالياً";
        }
      } else {
        statusRequest = StatusRequest.failure;
        errMessage.value = "رد غير صالح من السيرفر";
      }
    } catch (e) {
      statusRequest = StatusRequest.failure;
      errMessage.value = "حدث خطأ: $e";
    }

    isLoading(false);
    update();
  }

  @override
  void findComplaints(int id) {
    // 1. تفريغ القديم أولاً لضمان عدم حدوث تداخل
    selectedFiles.clear();
    selectedNote.clear();

    // 2. البحث عن الشكوى
    selectedComplaint = allComplaintsForCitizen.firstWhere(
      (complaint) => complaint["id"] == id,
      orElse: () => {},
    );

    if (selectedComplaint != null && selectedComplaint!.isNotEmpty) {
      // 3. تخزين الملفات في القائمة التي تعتمد عليها الويدجت
      // تأكد أن الحقل في قاعدة البيانات اسمه 'files'
      var filesData = selectedComplaint?["files"];
      if (filesData != null) {
        selectedFiles = List<Map<String, dynamic>>.from(filesData);
      }

      var notesData = selectedComplaint?["notes"];
      if (notesData != null) {
        selectedNote = List<Map<String, dynamic>>.from(notesData);
      }
    }
    update(); // تحديث الواجهة
  }

  @override
  void editComplaints() {
    Get.toNamed(
      AppRouts.editeComplaints,
      arguments: {"complaints_id": selectedComplaint?["id"] ?? 0},
    );
  }

  // --- دوال التحقق المساعدة ---

  bool hasFiles() => selectedFiles.isNotEmpty;

  bool hasNotes() => selectedNote.isNotEmpty;

  int filesCount() => selectedFiles.length;

  int noteCount() => selectedNote.length;

  // --- التعامل مع الملفات ---

  String? getFileUrl(int index) =>
      (selectedFiles.isEmpty) ? null : selectedFiles[index]["url"];

  String? getFileType(int index) =>
      (selectedFiles.isEmpty) ? null : selectedFiles[index]["type"];

  String? getNote(int index) =>
      (index >= selectedNote.length) ? null : selectedNote[index]["note"];

  Icon getFileIcon(String type) {
    if (type.contains("pdf"))
      return const Icon(Icons.picture_as_pdf, color: Colors.red);
    if (type.contains("image"))
      return const Icon(Icons.image, color: Colors.green);
    return const Icon(Icons.insert_drive_file);
  }

  Future<void> openFileFromComplaint(int fileIndex) async {
    if (fileIndex >= selectedFiles.length) return;

    final fileData = selectedFiles[fileIndex];
    String? rawUrl = fileData["url"];
    final type = fileData["type"]?.toString().toLowerCase() ?? "";

    if (rawUrl == null) return;

    // بناء الرابط الكامل (تأكد من مطابقة الـ baseUrl لما في الـ Widget)
    String baseUrl = "https://your-domain.com/";
    String finalUrl = rawUrl.startsWith("http") ? rawUrl : "$baseUrl$rawUrl";

    try {
      Get.rawSnackbar(message: "جاري التحميل...", duration: 1.seconds);

      final response = await http.get(Uri.parse(finalUrl));
      if (response.statusCode == 200) {
        final extension = type.contains("pdf") ? ".pdf" : ".png";
        final dir = await getTemporaryDirectory();
        final file = File("${dir.path}/temp_file_$fileIndex$extension");
        await file.writeAsBytes(response.bodyBytes);
        await OpenFilex.open(file.path);
      } else {
        Get.snackbar("Error", "فشل الوصول للملف: ${response.statusCode}");
      }
    } catch (e) {
      Get.snackbar("Error", "حدث خطأ أثناء فتح الملف: $e");
    }
  }
}
