import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/borrower/browse_books_controller.dart';
import '../../../core/constant/app_routs.dart';
import '../../../core/constant/library_theme.dart';
import '../../widget/borrower/borrower_empty_state.dart';
import '../../widget/library/library_app_bar.dart';

class BrowseBooks extends StatelessWidget {
  const BrowseBooks({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BrowseBooksController>();
    final isArabic = Get.locale?.languageCode == 'ar';
    final categories = controller.categories(isArabic: isArabic);

    return Scaffold(
      appBar: LibraryAppBar(title: 'Browse books'.tr),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              onChanged: controller.updateSearch,
              decoration: InputDecoration(
                hintText: 'Search title, author, or category'.tr,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: Obx(
                  () => controller.searchQuery.isEmpty
                      ? const SizedBox.shrink()
                      : IconButton(
                          onPressed: controller.clearSearch,
                          icon: const Icon(Icons.close_rounded),
                        ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = categories[index];
                return Obx(() {
                  final isSelected = controller.selectedCategory.value.isEmpty
                      ? category == 'All'.tr
                      : controller.selectedCategory.value == category;
                  return ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    selectedColor: LibraryTheme.navy,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : LibraryTheme.ink,
                      fontWeight: FontWeight.w700,
                    ),
                    onSelected: (_) {
                      controller.selectCategory(category, allLabel: 'All'.tr);
                      // TODO: Apply category filtering to GET /borrower/books.
                    },
                  );
                });
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              final books = controller.books;
              if (books.isEmpty) {
                return BorrowerEmptyState(
                  icon: Icons.menu_book_outlined,
                  title: 'No books available yet'.tr,
                  message:
                      'No titles match the selected search or category.'.tr,
                );
              }
              return LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 900
                      ? 4
                      : constraints.maxWidth >= 620
                      ? 3
                      : 2;
                  return GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: books.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: columns == 2 ? 0.68 : 0.72,
                    ),
                    itemBuilder: (context, index) {
                      final book = books[index];
                      final isArabic = Get.locale?.languageCode == 'ar';
                      return Card(
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => Get.toNamed(
                            AppRouts.bookDetails,
                            arguments: controller.bookDetailsArguments(
                              book,
                              isArabic: isArabic,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: Stack(
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: LibraryTheme.blueLight,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Center(
                                        child: Icon(
                                          Icons.menu_book_rounded,
                                          size: 52,
                                          color: LibraryTheme.navy,
                                        ),
                                      ),
                                    ),
                                    PositionedDirectional(
                                      top: 8,
                                      end: 8,
                                      child: Obx(() {
                                        final isFavorite = controller
                                            .isFavorite(book.id);
                                        return IconButton(
                                          tooltip: isFavorite
                                              ? 'Remove'.tr
                                              : 'Favorites'.tr,
                                          onPressed: () => controller
                                              .toggleFavorite(book.id),
                                          style: IconButton.styleFrom(
                                            backgroundColor: Theme.of(
                                              context,
                                            ).cardColor,
                                          ),
                                          icon: Icon(
                                            isFavorite
                                                ? Icons.favorite_rounded
                                                : Icons.favorite_border_rounded,
                                            color: isFavorite
                                                ? LibraryTheme.error
                                                : LibraryTheme.navy,
                                          ),
                                        );
                                      }),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  12,
                                  0,
                                  12,
                                  12,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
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
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            '${book.availableQuantity} ${'available'.tr}',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: book.availableQuantity > 0
                                                  ? LibraryTheme.success
                                                  : LibraryTheme.error,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          "${book.price.toStringAsFixed(0)}.sp",
                                          style: const TextStyle(
                                            color: LibraryTheme.navy,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
