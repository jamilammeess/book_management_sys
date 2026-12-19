import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/borrower/borrower_notifications_controller.dart';
import '../../widget/borrower/borrower_empty_state.dart';
import '../../widget/library/library_app_bar.dart';

class BorrowerNotifications extends StatelessWidget {
  const BorrowerNotifications({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BorrowerNotificationsController>();
    return Scaffold(
      appBar: LibraryAppBar(title: 'Notifications'.tr),
      body: Obx(() {
        if (controller.notifications.isEmpty) {
          return BorrowerEmptyState(
            icon: Icons.notifications_none_rounded,
            title: 'No notifications'.tr,
            message:
                'Request updates and return-date reminders will appear here.'
                    .tr,
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.notifications.length,
          itemBuilder: (context, index) {
            final notification = controller.notifications[index];
            final isArabic = Get.locale?.languageCode == 'ar';
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.notifications_outlined),
                title: Text(
                  isArabic
                      ? '${notification['title_ar'] ?? ''}'
                      : '${notification['title_en'] ?? ''}',
                ),
                subtitle: Text(
                  isArabic
                      ? '${notification['body_ar'] ?? ''}'
                      : '${notification['body_en'] ?? ''}',
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
