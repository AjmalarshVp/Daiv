import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/store/review/data/model/review_model.dart';
import 'package:daiv/module/store/review/domain/repositories/review_api.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

class ReviewApiImpl extends ReviewApi {
  final NetworkService networkService = NetworkService();

  @override
  Future<ReviewModel> getReviews(int productId) async {
    NetworkResponseModel response = await networkService.get(
      endpoint: ApiEndPoints.eCommProductReviews(productId),
    );
    if (response.error) {
      throw response;
    }

    return ReviewModel.fromJson(response.body);
  }
}
