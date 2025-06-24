import 'package:daiv/module/store/products/data/model/products_model.dart';

abstract class ProductApi {
  Future<ProductListModel> getProductsByCategory(int categoryId, bool isProduct,
      String sortBy, Map<String, dynamic>? queryParameters);

  Future<ProductListModel> getProductsBySubCategory(int subCategoryId,
      int category, String sortBy, Map<String, dynamic>? queryParameters);

  Future<bool> addedToFav(int id, String productType);
}
