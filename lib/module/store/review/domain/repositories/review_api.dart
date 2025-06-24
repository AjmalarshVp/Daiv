import 'package:daiv/module/store/review/data/model/review_model.dart';

abstract class ReviewApi {
  Future<ReviewModel> getReviews(int productId,String productType);
}
