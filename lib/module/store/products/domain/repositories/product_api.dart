import 'package:daiv/module/store/products/data/model/products_model.dart';

abstract class ProductApi {
  Future<ProductListModel> getProductsByCategory(int categoryId,bool isProduct);
  Future<ProductListModel> getProductsBySubCategory(int subCategoryId,int category);
}
