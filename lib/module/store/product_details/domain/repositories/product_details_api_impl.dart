import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/store/product_details/data/model/product_details_model.dart';
import 'package:daiv/module/store/product_details/domain/repositories/product_details_api.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

class ProductDetailsApiImpl extends ProductDetailsApi {
  final NetworkService networkService = NetworkService();

  @override
  Future<ProductDetailsModel> getProductDetails(
      int productId, String productType) async {
    NetworkResponseModel response = await networkService.get(
        endpoint: "${ApiEndPoints.eCommProductDetails}/$productId",
        queryParameters: {"productType": productType});
    if (response.error) {
      throw response;
    }
    return ProductDetailsModel.fromJson(response.body);
  }
}
