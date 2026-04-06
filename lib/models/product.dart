class ProductModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final List<String> imageUrls;
  final String category;
  final String condition;
  final String location;
  final String sellerId;
  final String sellerName;
  final String sellerAvatarUrl;
  final double sellerRating;
  final int viewCount;
  final int favoriteCount;
  final bool isFeatured;
  final bool isSold;
  final DateTime createdAt;
  bool isFavorited;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrls,
    required this.category,
    required this.condition,
    required this.location,
    required this.sellerId,
    required this.sellerName,
    required this.sellerAvatarUrl,
    required this.sellerRating,
    required this.viewCount,
    required this.favoriteCount,
    this.isFeatured = false,
    this.isSold = false,
    required this.createdAt,
    this.isFavorited = false,
  });
}
