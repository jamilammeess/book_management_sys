import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/borrower/book_details_controller.dart';
import '../../../core/constant/app_routs.dart';
import '../../../core/constant/library_theme.dart';
import '../../widget/borrower/borrower_empty_state.dart';
import '../../widget/library/library_app_bar.dart';
import '../../widget/library/library_primary_button.dart';

class BookDetails extends StatelessWidget {
  const BookDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookDetailsController>();
    final book = controller.book;
    final availableQuantity = book?['available_quantity'];
    final canBorrow = availableQuantity is num && availableQuantity > 0;

    return Scaffold(
      appBar: LibraryAppBar(
        title: 'Book details'.tr,
        actions: book == null
            ? null
            : [
                Obx(() {
                  final bookId = '${book['id'] ?? ''}';
                  final isFavorite = controller.isFavorite(bookId);
                  return IconButton(
                    tooltip: isFavorite ? 'Remove'.tr : 'Favorites'.tr,
                    onPressed: bookId.isEmpty
                        ? null
                        : () => controller.toggleFavorite(bookId),
                    icon: Icon(
                      isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: isFavorite ? LibraryTheme.error : null,
                    ),
                  );
                }),
              ],
      ),
      //--------------------------------------------------------------
      body: book == null
          ? BorrowerEmptyState(
              icon: Icons.menu_book_outlined,
              title: 'Book details unavailable'.tr,
              message:
                  'Select an available book from the catalog after the books API is connected.'
                      .tr,
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  height: 220,
                  decoration: BoxDecoration(
                    color: LibraryTheme.navy.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  //---------------------------------------------add image with book cover if available
                  child: const Icon(
                    Icons.menu_book_rounded,
                    size: 92,
                    color: LibraryTheme.navy,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  '${book['title'] ?? ''}',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: LibraryTheme.navy,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${book['author'] ?? ''}',
                  style: const TextStyle(
                    color: LibraryTheme.muted,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _detailChip(Icons.category_outlined, '${book['category']}'),
                    _detailChip(
                      Icons.inventory_2_outlined,
                      '${book['available_quantity']} ${'available'.tr}',
                    ),
                    _detailChip(
                      Icons.payments_outlined,
                      book['price'].toString(),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Description'.tr,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  '${book['description'] ?? ''}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
              ],
            ),
      bottomNavigationBar: book == null
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: LibraryPrimaryButton(
                  label: 'Request borrowing'.tr,
                  icon: Icons.assignment_add,
                  onPressed: canBorrow
                      ? () {
                          Get.toNamed(
                            AppRouts.borrowingRequest,
                            arguments: book,
                          );
                        }
                      : null,
                ),
              ),
            ),
    );
  }

  Widget _detailChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: LibraryTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: LibraryTheme.navy.withValues(alpha: 0.10)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: LibraryTheme.blue),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
