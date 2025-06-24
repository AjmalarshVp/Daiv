import 'package:daiv/module/store/favourite/data/model/favourite_model.dart';

abstract class FavouriteApi {
  Future<FavouriteModel> getFavourites();

  Future<bool> addFavourite(int productId, String productType);

  Future<bool> deleteFavourite(int productId);
}
