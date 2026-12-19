import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/borrower/borrower_home_controller.dart';
import '../../../core/constant/app_routs.dart';
import '../../../core/constant/library_theme.dart';
import '../../widget/library/library_app_bar.dart';

class BorrowerHome extends StatelessWidget {
  const BorrowerHome({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BorrowerHomeController>();
    final isArabic = Get.locale?.languageCode == 'ar';
    final categoryNames = controller.categories(isArabic: isArabic);
    final categoryIcons = [
      Icons.menu_book_outlined,
      Icons.computer_outlined,
      Icons.science_outlined,
      Icons.history_edu_outlined,
      Icons.psychology_outlined,
      Icons.business_center_outlined,
      Icons.auto_stories_outlined,
      Icons.child_care_outlined,
    ];
    final categories = [
      for (var i = 0; i < categoryNames.length; i++)
        (categoryIcons[i], categoryNames[i]),
    ];

    return Scaffold(
      appBar: LibraryAppBar(
        title: 'Library'.tr,
        actions: [
          IconButton(
            tooltip: 'Notifications'.tr,
            onPressed: () => Get.toNamed(AppRouts.notificationPagInner),
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          IconButton(
            tooltip: 'Favorites'.tr,
            onPressed: () => Get.toNamed(AppRouts.favorites),
            icon: const Icon(Icons.favorite_border_rounded),
          ),
          IconButton(
            tooltip: 'Profile'.tr,
            onPressed: () => Get.toNamed(AppRouts.borrowerProfile),
            icon: const Icon(Icons.person_outline_rounded),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 700;
            final horizontalPadding = isWide
                ? LibraryTheme.pagePaddingWide
                : LibraryTheme.pagePadding;
            return ListView(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                12,
                horizontalPadding,
                24,
              ),
              children: [
                TextField(
                  onChanged: controller.updateSearch,
                  onSubmitted: (_) => Get.toNamed(AppRouts.browseBooks),
                  decoration: InputDecoration(
                    hintText: 'Search title or author'.tr,
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: IconButton(
                      tooltip: 'Browse'.tr,
                      onPressed: () => Get.toNamed(AppRouts.browseBooks),
                      icon: const Icon(Icons.tune_rounded),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Browse by category'.tr,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: categories.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isWide ? 3 : 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: isWide ? 2.2 : 1.55,
                  ),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(
                        LibraryTheme.radiusMedium,
                      ),
                      onTap: () {
                    
                        controller.selectCategory(category.$2);
                        Get.toNamed(AppRouts.browseBooks);
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(
                            LibraryTheme.radiusMedium,
                          ),
                          border: Border.all(color: LibraryTheme.border),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Icon(category.$1, color: LibraryTheme.blue),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  category.$2,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Available books'.tr,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    TextButton(
                      onPressed: () => Get.toNamed(AppRouts.browseBooks),
                      child: Text('View all'.tr),
                    ),
                  ],
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(
                      LibraryTheme.radiusMedium,
                    ),
                    border: Border.all(color: LibraryTheme.border),
                  ),
                  child: Obx(() {
                    final isArabic = Get.locale?.languageCode == 'ar';
                    final preview = controller.availablePreview;
                    if (preview.isEmpty) {
                      return Text(
                        'No books available yet'.tr,
                        textAlign: TextAlign.center,
                      );
                    }
                    return SizedBox(
                      height: 210,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: preview.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final book = preview[index];
                          return SizedBox(
                            width: isWide ? 220 : 170,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(
                                LibraryTheme.radiusMedium,
                              ),
                              onTap: () => Get.toNamed(
                                AppRouts.bookDetails,
                                arguments: controller.bookDetailsArguments(
                                  book,
                                  isArabic: isArabic,
                                ),
                              ),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: BorderRadius.circular(
                                    LibraryTheme.radiusMedium,
                                  ),
                                  border: Border.all(
                                    color: LibraryTheme.border,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: LibraryTheme.blueLight,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: const Icon(
                                          Icons.menu_book_rounded,
                                          size: 44,
                                          color: LibraryTheme.navy,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      isArabic ? book.titleAr : book.titleEn,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      book.author,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
