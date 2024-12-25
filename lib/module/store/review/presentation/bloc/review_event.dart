part of 'review_bloc.dart';

sealed class ReviewEvent {
  const ReviewEvent();
}

class GetReviews extends ReviewEvent {
  final int productId;
  GetReviews({required this.productId});
}
