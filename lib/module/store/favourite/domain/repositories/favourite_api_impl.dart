import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/store/products/data/model/products_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

import 'favourite_api.dart';

class FavouriteApiImpl extends FavouriteApi {
  final NetworkService networkService = NetworkService();

  @override
  Future<ProductListModel> getFavourites() async {
    NetworkResponseModel response = await networkService.get(
      endpoint: ApiEndPoints.eCommFavourites,
    );
    if (response.error) {
      throw response;
    }

    return ProductListModel.fromJson(response.body);
  }

  @override
  Future<bool> addFavourite(int productId) async {
    NetworkResponseModel response = await networkService.post(
      endpoint: '${ApiEndPoints.eCommAddFavourite}/$productId',
    );
    if (response.error) {
      throw response;
    }
    return Future.value(true);
  }

  @override
  Future<bool> deleteFavourite(int productId) async {
    NetworkResponseModel response = await networkService.delete(
      endpoint: '${ApiEndPoints.eCommDeleteFavourite}/$productId',
    );
    if (response.error) {
      throw response;
    }
    return Future.value(true);
  }
}
