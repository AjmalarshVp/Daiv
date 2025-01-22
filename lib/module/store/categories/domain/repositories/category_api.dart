import 'package:daiv/module/store/categories/data/model/categories_model.dart';
import 'package:daiv/module/store/categories/data/model/sub_categories_model.dart';

abstract class CategoryApi {
  Future<CategoriesModel> getCategories();
  Future<SubCategoriesModel> getSubCategories(int categoryId);
}
