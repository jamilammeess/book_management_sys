import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/borrower/borrowing_history_controller.dart';
import '../../widget/borrower/borrower_empty_state.dart';
import '../../widget/library/library_app_bar.dart';

class BorrowingHistory extends StatelessWidget {
  const BorrowingHistory({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BorrowingHistoryController>();
    return Scaffold(
      appBar: LibraryAppBar(title: 'Borrowing history'.tr),
      body: Obx(() {
        if (controller.history.isEmpty) {
          return BorrowerEmptyState(
            icon: Icons.history_rounded,
            title: 'No borrowing history'.tr,
            message:
                'Completed and returned borrowing records will appear here.'.tr,
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.history.length,
          itemBuilder: (context, index) {
            final item = controller.history[index];
            final bookIds = (item['book_ids'] as List?) ?? [];
            final isArabic = Get.locale?.languageCode == 'ar';
            final bookTitles = controller
                .booksFor(item)
                .map((book) => isArabic ? book.titleAr : book.titleEn)
                .join(', ');
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.history_rounded),
                title: Text('${item['id']}'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (bookTitles.isNotEmpty) Text(bookTitles),
                    Text(
                      '${'Borrowed'.tr}: ${item['borrowed_at']} • ${'Returned'.tr}: ${item['returned_at']}',
                    ),
                  ],
                ),
                //------------------------------------------------------
                trailing: Text(
                  '${bookIds.length}',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
