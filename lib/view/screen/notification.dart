import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constant/app_color.dart';
import '../../../controller/notification_controller.dart';
import '../../../core/class/statuse_request.dart';

class NotificationPageInner extends StatelessWidget {
  const NotificationPageInner({super.key});

  @override
  Widget build(BuildContext context) {
    // استخدم Get.find إذا كنت قد قمت بعمل put بالفعل في مكان آخر،
    // أو اتركها Get.put إذا كانت هذه الصفحة هي المسؤولة عن إنشاء الكنترولر.
    NotificationController controller = Get.put(NotificationController());

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backGroundColor2,
        title: Text(
          "Notifications".tr,
          style: TextStyle(
            color: AppColor.backGroundColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: InkWell(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios, color: AppColor.backGroundColor),
        ),
      ),
      backgroundColor: AppColor.backGroundColor2,
      body: GetBuilder<NotificationController>(
        builder: (controller) {
          if (controller.statusRequest == StatusRequest.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.notifications.isEmpty) {
            return _buildEmptyState();
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            itemCount: controller.notifications.length,
            itemBuilder: (context, index) {
              final Map notification = controller.notifications[index];

              final int notifId = notification["id"] ?? 0;
              final String notifTitle = notification["title"] ?? "No Title".tr;
              final String notifBody = notification["body"] ?? "No Body".tr;

              final String notifTime =
                  notification["created_at"]?.toString() ?? "";

              return InkWell(
                onTap: () {
                  controller.markAsRead(notifId);
                },
                onLongPress: () {
                  _showDeleteDialog(controller, notifId);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 10,
                  ),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: AppColor.white.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: AppColor.backGroundColor,
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Icon(
                              Icons.circle,
                              size: 10,
                              color: AppColor.backGroundColor,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              notifTitle,
                              style: TextStyle(
                                color: AppColor.backGroundColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Text(
                            notifTime,
                            style: const TextStyle(
                              color: AppColor.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        notifBody,
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 14,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // دالة منفصلة للحالة الفارغة لتنظيم الكود
  Widget _buildEmptyState() {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColor.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "No new notifications".tr,
              style: TextStyle(
                color: AppColor.backGroundColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            const Icon(Icons.notifications_off, size: 40, color: AppColor.grey),
          ],
        ),
      ),
    );
  }

  // دالة حوار الحذف
  void _showDeleteDialog(NotificationController controller, int id) {
    Get.defaultDialog(
      title: "Delete Notification".tr,
      middleText: "Are you sure you want to delete this notification?".tr,
      actions: [
        ElevatedButton(
          onPressed: () => Get.back(),
          style: ElevatedButton.styleFrom(backgroundColor: AppColor.grey),
          child: Text("Cancel".tr, style: TextStyle(color: AppColor.white)),
        ),
        ElevatedButton(
          onPressed: () {
            controller.deleteNotification(id);
            Get.back();
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          child: Text("Delete".tr, style: TextStyle(color: AppColor.white)),
        ),
      ],
    );
  }
}
