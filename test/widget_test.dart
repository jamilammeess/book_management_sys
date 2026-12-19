import 'package:flutter_test/flutter_test.dart';
import 'package:government_complaints/controller/borrower/borrower_data_controller.dart';
import 'package:government_complaints/data/test_remote_data.dart';

void main() {
  test('borrower favorite state toggles locally', () {
    final controller = BorrowerDataController();

    controller.toggleFavorite('book-1');
    expect(controller.favoriteIds, contains('book-1'));

    controller.toggleFavorite('book-1');
    expect(controller.favoriteIds, isNot(contains('book-1')));
  });

  test('borrower test request is local only', () async {
    final controller = BorrowerDataController();
    final book = TestRemoteData.books.first;
    final submitted = await controller.submitBorrowingRequest({
      'location': 'Test pickup',
      'payment_method': 'Cash',
      'payment_reference': '',
      'return_date': DateTime(2026, 12, 20),
    }, book: controller.bookDetailsArguments(book, isArabic: true));

    expect(submitted, isTrue);
    expect(controller.activeRequests.single['total'], book.price);
    expect(
      controller.activeRequests.single['items'].single['title_ar'],
      book.titleAr,
    );
    expect(
      controller.activeRequests.single['items'].single['title_en'],
      book.titleEn,
    );
  });

  test('book search matches translated categories', () {
    final controller = BorrowerDataController()
      ..books.addAll(TestRemoteData.books);
    final book = TestRemoteData.books.first;

    controller.searchQuery.value = book.categoryAr;

    expect(controller.filteredBooks(), contains(book));
  });

  test('test remote data contains complete borrower datasets', () {
    expect(TestRemoteData.books, hasLength(24));
    expect(TestRemoteData.categoriesAr, hasLength(8));
    expect(TestRemoteData.categoriesEn, hasLength(8));
    expect(TestRemoteData.activeRequests, hasLength(3));
    expect(TestRemoteData.notifications, hasLength(4));
    expect(TestRemoteData.favoriteIds, hasLength(4));
  });
}
