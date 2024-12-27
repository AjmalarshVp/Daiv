import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/store/products/data/model/products_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

import 'product_api.dart';

class ProductApiImpl extends ProductApi {
  final NetworkService networkService = NetworkService();

  @override
  Future<ProductListModel> getProductsByCategory(int categoryId) async {
    NetworkResponseModel response = await networkService.get(
      endpoint: ApiEndPoints.eCommProductsByCategory(categoryId),
    );
    if (response.error) {
      throw response;
    }

    return ProductListModel.fromJson(response.body);
  }

  @override
  Future<ProductListModel> getProductsBySubCategory(int subCategoryId) async {
    NetworkResponseModel response = await networkService.get(
      endpoint: ApiEndPoints.eCommProductsBySubCategory(subCategoryId),
    );
    if (response.error) {
      throw response;
    }

    return ProductListModel.fromJson(response.body);
  }
}
