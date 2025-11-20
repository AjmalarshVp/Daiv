import 'package:daiv/module/store/sort_and_filter/data/model/filter_categories_model.dart';

abstract class SortAndFilterApi {
  Future<FilterCategoriesModel> getFilterCategories();
}
