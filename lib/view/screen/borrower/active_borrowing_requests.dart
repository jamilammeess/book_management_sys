import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/borrower/active_borrowing_requests_controller.dart';
import '../../../core/constant/app_routs.dart';
import '../../../core/constant/library_theme.dart';
import '../../widget/borrower/borrower_empty_state.dart';
import '../../widget/library/library_app_bar.dart';
import '../../widget/library/library_status_badge.dart';

class ActiveBorrowingRequests extends StatelessWidget {
  const ActiveBorrowingRequests({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ActiveBorrowingRequestsController>();
    return Scaffold(
      appBar: LibraryAppBar(
        title: 'Active requests'.tr,
        actions: [
          IconButton(
            tooltip: 'Borrowing history'.tr,
            onPressed: () => Get.toNamed(AppRouts.borrowingHistory),
            icon: const Icon(Icons.history_rounded),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.requests.isEmpty) {
          return BorrowerEmptyState(
            icon: Icons.assignment_outlined,
            title: 'No active requests'.tr,
            message:
                'Your borrowing requests and their status will appear here.'.tr,
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.requests.length,
          itemBuilder: (context, index) {
            //-------------------------------------------------------------controller
            final request = controller.requests[index];
            final status = '${request['status'] ?? 'قيد التحضير'}';
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${request['title'] ?? 'Borrowing request'.tr}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${request['id']} • ${request['created_at']}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 12),
                    //--------------------------------------------------------widget-----controller
                    LibraryStatusBadge(label: status, status: status),
                    //--------------------------------------------------------widget-----controller
                    const SizedBox(height: 12),
                    ...((request['items'] as List?) ?? []).map((item) {
                      final isArabic = Get.locale?.languageCode == 'ar';
                      final title = isArabic
                          ? item['title_ar']
                          : item['title_en'];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          children: [
                            const Icon(Icons.menu_book_outlined, size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '$title — ${'Return date'.tr}: ${item['return_date']}',
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 8),
                    Text(
                      '${'Payment method'.tr}: ${request['payment_method']}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    _statusRow(status),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _statusRow(String status) {
    final statuses = ['قيد التحضير', 'تم الإرسال', 'مستلمة'];
    final index = statuses.indexOf(status);
    return Column(
      children: [
        for (var i = 0; i < statuses.length; i++)
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: i <= index
                      ? LibraryTheme.success
                      : LibraryTheme.muted.withValues(alpha: 0.25),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Text(
                    statuses[i],
                    style: TextStyle(
                      color: i <= index ? LibraryTheme.ink : LibraryTheme.muted,
                      fontWeight: i == index
                          ? FontWeight.w800
                          : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
