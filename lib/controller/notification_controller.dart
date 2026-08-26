import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/core/class/statuse_request.dart';

import '../core/function/handiling_data.dart';
import '../core/services/services.dart';
import '../data/data_source/remot/notification_data.dart';

class NotificationController extends GetxController {
  StatusRequest statusRequest = StatusRequest.none;
  List notifications = [];

  MyServices myServices = Get.find();
  NotificationData notificationData = Get.find();

  @override
  void onInit() {
    fetchNotifications();
    super.onInit();
  }

  Future<void> fetchNotifications() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await notificationData.showNotifications();
    statusRequest = handilingData(response);

    if (StatusRequest.success == statusRequest) {
      if (response["status"] == "success") {
        notifications.clear();
        notifications.addAll(response["notifications"]);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  // تحويل الإشعار لمقروء (رابط POST)
  void markAsRead(int notificationId) async {
    // تحديث السيرفر
    var response = await notificationData.markAsReadNotify(notificationId);
    StatusRequest markStatus = handilingData(response);

    if (markStatus == StatusRequest.success) {
      if (response["status"] == "success") {
        print('Notification $notificationId marked as read in server.');
      }
    }
  }

  // حذف الإشعار نهائياً
  void deleteNotification(int notificationId) async {
    notifications.removeWhere((notif) => notif["id"] == notificationId);
    update();
    var response = await notificationData.deleteNotifications(notificationId);
    StatusRequest deleteStatus = handilingData(response);
    if (deleteStatus == StatusRequest.success) {
      if (response["status"] == "success") {
        Get.snackbar(
          "نجاح",
          "تم حذف الإشعار بنجاح",
          backgroundColor: Colors.green.withOpacity(0.7),
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: const Duration(seconds: 2),
        );
      }
    } else {
      fetchNotifications();
      Get.snackbar("خطأ", "فشل حذف الإشعار من السيرفر");
    }
  }
}

// notifications = [
// Notification(
// id: '1',
// title: 'New Update on Complaint #COMP-2025-DZRQA-6253d',
// body: 'A new note has been added to your complaint: "Coordinating with related departments."',
// time: '5 min ago',
// isRead: false,
// ),
// Notification(
// id: '2',
// title: 'Complaint #COMP-2025-DZRQA-6253d Closed',
// body: 'Your complaint "Transaction Delay" has been closed successfully at your request.',
// time: '1 hour ago',
// isRead: true,
// ),
// Notification(
// id: '3',
// title: 'New Complaint Submitted Successfully',
// body: 'Your complaint "Employee Complaint" with reference #COMP-2025-HYW74-2a9e9 has been submitted.',
// time: '3 hours ago',
// isRead: false,
// ),
// Notification(
// id: '4',
// title: 'Reminder: Action Required',
// body: 'Your request for a detailed report is awaiting your confirmation.',
// time: 'Yesterday',
// isRead: true,
// ),
// Notification(
// id: '5',
// title: 'System Maintenance Notice',
// body: 'The system will undergo scheduled maintenance tonight from 1 AM to 3 AM. Services may be affected.',
// time: '2 days ago',
// isRead: true,
// ),
// ];
