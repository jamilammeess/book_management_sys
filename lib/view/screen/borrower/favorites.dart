import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/borrower/favorites_controller.dart';
import '../../../core/constant/app_routs.dart';
import '../../widget/borrower/borrower_empty_state.dart';
import '../../widget/library/library_app_bar.dart';

class Favorites extends StatelessWidget {
  const Favorites({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FavoritesController>();
    return Scaffold(
      appBar: LibraryAppBar(title: 'Favorites'.tr),
      body: Obx(() {
        if (controller.favoriteIds.isEmpty) {
          return BorrowerEmptyState(
            icon: Icons.favorite_border_rounded,
            title: 'No favorite books'.tr,
            message:
                'Books you mark as favorites will appear here after the catalog is loaded.'
                    .tr,
            action: TextButton.icon(
              onPressed: () => Get.toNamed(AppRouts.browseBooks),
              icon: const Icon(Icons.search_rounded),
              label: Text('Browse'.tr),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.books.length,
          itemBuilder: (context, index) {
            final book = controller.books[index];
            final isArabic = Get.locale?.languageCode == 'ar';
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.menu_book_outlined),
                title: Text(isArabic ? book.titleAr : book.titleEn),
                subtitle: Text(book.author),
                onTap: () => Get.toNamed(
                  AppRouts.bookDetails,
                  arguments: controller.bookDetailsArguments(
                    book,
                    isArabic: isArabic,
                  ),
                ),
                trailing: IconButton(
                  tooltip: 'Remove'.tr,
                  onPressed: () => controller.removeFavorite(book.id),
                  icon: const Icon(Icons.favorite, color: Colors.redAccent),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
