import 'package:daiv/module/store/products/data/model/products_model.dart';

abstract class FavouriteApi {
  Future<ProductListModel> getFavourites();
  Future<bool> addFavourite(int productId);
  Future<bool> deleteFavourite(int productId);
}
