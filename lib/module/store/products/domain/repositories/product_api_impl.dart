import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/store/products/data/model/products_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

import 'product_api.dart';

class ProductApiImpl extends ProductApi {
  final NetworkService networkService = NetworkService();

  @override
  Future<ProductListModel> getProductsByCategory(int categoryId, bool isProduct,
      String? sortBy, Map<String, dynamic>? queryParameter) async {
    final queryParams = (queryParameter != null && queryParameter.isNotEmpty)
        ? queryParameter
        : {
            "productType": isProduct ? "PRODUCT" : "PUJA_KIT",
            "sortBy": sortBy,
          };
    NetworkResponseModel response = await networkService.get(
        endpoint: ApiEndPoints.eCommProductsByCategory(categoryId),
        queryParameters: queryParams);
    if (response.error) {
      throw response;
    }

    return ProductListModel.fromJson(response.body);
  }

  @override
  Future<ProductListModel> getProductsBySubCategory(
      int subCategoryId,
      int category,
      String? sortBy,
      Map<String, dynamic>? queryParameter) async {
    final queryParams = (queryParameter != null && queryParameter.isNotEmpty)
        ? queryParameter
        : {"productType": "PRODUCT", "subCategoryIds": subCategoryId};
    NetworkResponseModel response = await networkService.get(
      endpoint:
          ApiEndPoints.eCommProductsBySubCategory(subCategoryId, category),
      queryParameters: queryParams,
    );
    if (response.error) {
      throw response;
    }

    return ProductListModel.fromJson(response.body);
  }

  @override
  Future<bool> addedToFav(int id, String productType) async {
    NetworkResponseModel response = await networkService.post(
      endpoint: "${ApiEndPoints.eCommAddFavourite}$id",
      queryParameters: {"productType": productType},
    );
    if (response.error) {
      throw response;
    }
    if (response.body["favouriteId"] != null) {
      return true;
    }

    return false;
  }
}
