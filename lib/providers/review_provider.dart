import 'package:flutter/foundation.dart';
import '../models/review.dart';
import '../services/mock_data_service.dart';

class ReviewProvider extends ChangeNotifier {
  final Map<String, List<ReviewModel>> _reviewsBySeller = {};

  List<ReviewModel> getReviewsForSeller(String sellerId) {
    if (!_reviewsBySeller.containsKey(sellerId)) {
      _reviewsBySeller[sellerId] =
          MockDataService.getReviewsForSeller(sellerId);
    }
    return _reviewsBySeller[sellerId]!;
  }

  double getAverageRating(String sellerId) {
    final reviews = getReviewsForSeller(sellerId);
    if (reviews.isEmpty) return 0;
    return reviews.fold(0.0, (sum, r) => sum + r.rating) / reviews.length;
  }

  Future<void> addReview({
    required String reviewerId,
    required String reviewerName,
    required String reviewerAvatarUrl,
    required String sellerId,
    required double rating,
    required String comment,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final review = ReviewModel(
      id: 'r_${DateTime.now().millisecondsSinceEpoch}',
      reviewerId: reviewerId,
      reviewerName: reviewerName,
      reviewerAvatarUrl: reviewerAvatarUrl,
      sellerId: sellerId,
      rating: rating,
      comment: comment,
      createdAt: DateTime.now(),
    );
    _reviewsBySeller[sellerId] ??= [];
    _reviewsBySeller[sellerId]!.insert(0, review);
    notifyListeners();
  }
}
