import 'package:daiv/module/store/favourite/data/model/favourite_model.dart';

import '../../../products/data/model/products_model.dart';


abstract class FavouriteApi {
  Future<ProductListModel> getFavourites();

  Future<bool> addFavourite(int productId, String productType);

  Future<bool> deleteFavourite(int productId);
}
