class Book {
  const Book({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.author,
    required this.categoryAr,
    required this.categoryEn,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.totalQuantity,
    required this.availableQuantity,
    required this.price,
    this.coverAsset,
    this.isAvailable = true,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final String author;
  final String categoryAr;
  final String categoryEn;
  final String descriptionAr;
  final String descriptionEn;
  final int totalQuantity;
  final int availableQuantity;
  final double price;
  final String? coverAsset;
  final bool isAvailable;
}
