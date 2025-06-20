part of 'review_bloc.dart';

sealed class ReviewEvent {
  const ReviewEvent();
}

class GetReviews extends ReviewEvent {
  final int productId;
  final String productType;

  GetReviews({required this.productId, required this.productType});
}
