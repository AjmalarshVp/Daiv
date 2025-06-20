import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/store/products/data/model/products_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

import 'product_api.dart';

class ProductApiImpl extends ProductApi {
  final NetworkService networkService = NetworkService();

  @override
  Future<ProductListModel> getProductsByCategory(
      int categoryId, bool isProduct) async {
    NetworkResponseModel response = await networkService.get(
        endpoint: ApiEndPoints.eCommProductsByCategory(categoryId),
        queryParameters: {"productType": isProduct ? "PRODUCT" : "PUJA_KIT"});
    if (response.error) {
      throw response;
    }

    return ProductListModel.fromJson(response.body);
  }

  @override
  Future<ProductListModel> getProductsBySubCategory(
      int subCategoryId, int category) async {
    NetworkResponseModel response = await networkService.get(
        endpoint:
            ApiEndPoints.eCommProductsBySubCategory(subCategoryId, category),
        queryParameters: {
          "productType": "PRODUCT",
          "subCategoryIds": subCategoryId
        });
    if (response.error) {
      throw response;
    }

    return ProductListModel.fromJson(response.body);
  }
}
