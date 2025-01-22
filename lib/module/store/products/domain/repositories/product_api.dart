import 'package:daiv/module/store/products/data/model/products_model.dart';

abstract class ProductApi {
  Future<ProductListModel> getProductsByCategory(int categoryId);
  Future<ProductListModel> getProductsBySubCategory(int subCategoryId);
}
