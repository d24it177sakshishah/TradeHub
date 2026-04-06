class ReviewModel {
  final String id;
  final String reviewerId;
  final String reviewerName;
  final String reviewerAvatarUrl;
  final String sellerId;
  final String? productId;
  final double rating;
  final String comment;
  final DateTime createdAt;

  const ReviewModel({
    required this.id,
    required this.reviewerId,
    required this.reviewerName,
    required this.reviewerAvatarUrl,
    required this.sellerId,
    this.productId,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });
}
