import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/store/sort_and_filter/data/model/filter_categories_model.dart';
import 'package:daiv/module/store/sort_and_filter/domain/repositories/sort_and_filter_api.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

class SortAndFilterApiImpl extends SortAndFilterApi {
  final NetworkService networkService = NetworkService();

  @override
  Future<FilterCategoriesModel> getFilterCategories() async {
    NetworkResponseModel response = await networkService.get(
        endpoint: ApiEndPoints.eCommGetSubCategories,);
        // queryParameters: {"productType": productType});
    if (response.error) {
      throw response;
    }

    return FilterCategoriesModel.fromJson(response.body);
  }
}
