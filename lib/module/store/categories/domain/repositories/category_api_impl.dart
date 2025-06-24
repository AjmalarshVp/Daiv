import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/store/categories/data/model/categories_model.dart';
import 'package:daiv/module/store/categories/data/model/sub_categories_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

import 'category_api.dart';

class CategoryApiImpl extends CategoryApi {
  final NetworkService networkService = NetworkService();

  @override
  Future<CategoriesModel> getCategories() async {
    NetworkResponseModel response = await networkService.get(
      endpoint: ApiEndPoints.eCommCategories,

    );
    if (response.error) {
      throw response;
    }

    return CategoriesModel.fromJson(response.body);
  }

  @override
  Future<SubCategoriesModel> getSubCategories(int categoryId) async {
    NetworkResponseModel response = await networkService.get(
      endpoint: ApiEndPoints.eCommSubCategories(categoryId),

    );
    if (response.error) {
      throw response;
    }
    return SubCategoriesModel.fromJson(response.body);
  }
}
