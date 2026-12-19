import 'package:get/get.dart';

import '../../data/data_model/book.dart';
import '../../data/test_remote_data.dart';

class BorrowerDataController extends GetxController {
  final searchQuery = ''.obs;
  final selectedCategory = ''.obs;
  final isLoading = false.obs;
  final RxList<Book> books = <Book>[].obs;
  final RxList<String> favoriteIds = <String>[].obs;
  final RxList<Map<String, dynamic>> activeRequests =
      <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> borrowingHistory =
      <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> notifications =
      <Map<String, dynamic>>[].obs;
  final RxMap<String, String> borrowerProfile = <String, String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    if (!USE_TEST_REMOTE_DATA) return;

    books.assignAll(TestRemoteData.books);
    favoriteIds.assignAll(TestRemoteData.favoriteIds);
    activeRequests.assignAll(
      TestRemoteData.activeRequests.map(
        (item) => Map<String, dynamic>.from(item),
      ),
    );
    borrowingHistory.assignAll(
      TestRemoteData.borrowingHistory.map(
        (item) => Map<String, dynamic>.from(item),
      ),
    );
    notifications.assignAll(
      TestRemoteData.notifications.map(
        (item) => Map<String, dynamic>.from(item),
      ),
    );
    borrowerProfile.assignAll(TestRemoteData.borrowerProfile);
  }

  List<Book> filteredBooks({bool availableOnly = false}) {
    final normalizedQuery = searchQuery.value.trim().toLowerCase();
    final normalizedCategory = selectedCategory.value.trim().toLowerCase();
    return books.where((book) {
      if (availableOnly && book.availableQuantity <= 0) return false;
      final matchesCategory =
          normalizedCategory.isEmpty ||
          book.categoryAr.toLowerCase() == normalizedCategory ||
          book.categoryEn.toLowerCase() == normalizedCategory;
      if (!matchesCategory) return false;
      if (normalizedQuery.isEmpty) return true;
      return book.titleAr.toLowerCase().contains(normalizedQuery) ||
          book.titleEn.toLowerCase().contains(normalizedQuery) ||
          book.author.toLowerCase().contains(normalizedQuery) ||
          book.categoryAr.toLowerCase().contains(normalizedQuery) ||
          book.categoryEn.toLowerCase().contains(normalizedQuery);
    }).toList();
  }

  Map<String, dynamic> bookDetailsArguments(
    Book book, {
    required bool isArabic,
  }) {
    return {
      'id': book.id,
      'title': isArabic ? book.titleAr : book.titleEn,
      'title_ar': book.titleAr,
      'title_en': book.titleEn,
      'author': book.author,
      'category': isArabic ? book.categoryAr : book.categoryEn,
      'category_ar': book.categoryAr,
      'category_en': book.categoryEn,
      'available_quantity': book.availableQuantity,
      'total_quantity': book.totalQuantity,
      'price': book.price,
      'description': isArabic ? book.descriptionAr : book.descriptionEn,
      'description_ar': book.descriptionAr,
      'description_en': book.descriptionEn,
    };
  }

  Book? findBook(String id) {
    for (final book in books) {
      if (book.id == id) return book;
    }
    return null;
  }

  bool isFavorite(String bookId) => favoriteIds.contains(bookId);

  void toggleFavorite(String bookId) {
    if (favoriteIds.contains(bookId)) {
      favoriteIds.remove(bookId);
    } else {
      favoriteIds.add(bookId);
    }
  }

  // TODO: Create a borrowing request.
  // POST /borrower/borrowing-requests
  // Authorization: Bearer token
  // Request: { book_items: [{ book_id, return_date }], location, payment_method, payment_reference }
  // Response: { id, status, items, location, return_dates }
  // Integration location: call this after request-form validation succeeds.
  Future<bool> submitBorrowingRequest(
    Map<String, dynamic> request, {
    required Map<String, dynamic> book,
  }) async {
    if (!USE_TEST_REMOTE_DATA) return false;

    final bookId = book['id'];
    final titleAr = book['title_ar'];
    final titleEn = book['title_en'];
    final price = book['price'];
    final returnDate = request['return_date'];
    if (bookId is! String ||
        titleAr is! String ||
        titleEn is! String ||
        price is! num ||
        returnDate is! DateTime) {
      throw ArgumentError('A valid book and return date are required.');
    }

    final now = DateTime.now();
    final date = DateTime(returnDate.year, returnDate.month, returnDate.day);
    activeRequests.insert(0, {
      'id': 'TEST-REQ-${now.microsecondsSinceEpoch}',
      'status': 'قيد التحضير',
      'created_at':
          '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}',
      'location': request['location'],
      'payment_method': request['payment_method'],
      'payment_reference': request['payment_reference'],
      'total': price.toDouble(),
      'items': [
        {
          'book_id': bookId,
          'title_ar': titleAr,
          'title_en': titleEn,
          'return_date':
              '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}',
        },
      ],
    });
    return true;
  }

  // TODO: Fetch active requests.
  // GET /borrower/borrowing-requests/active
  // Response: { data: [{ id, status, books, return_dates, created_at }] }

  // TODO: Fetch borrowing history.
  // GET /borrower/borrowing-history
  // Response: { data: [{ id, books, borrowed_at, returned_at, status }] }

  // TODO: Fetch notifications and return-date reminders.
  // GET /borrower/notifications
  // Response: { data: [{ id, title, body, created_at, is_read }] }
}
