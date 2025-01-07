import 'package:daiv/module/pujari/data/model/category_detail_model.dart';
import 'package:daiv/module/pujari/data/model/category_model.dart';
import 'package:daiv/module/pujari/data/model/dyanmic_json_model.dart';
import 'package:daiv/module/pujari/data/model/filtered_pujari_model.dart';
import 'package:daiv/module/pujari/data/model/option_model.dart';
import 'package:daiv/module/pujari/data/model/sub_category_model.dart';

abstract class PujariRepo {
  Future<List<Response>> getAllPujariCategory();
  Future<List<SubCategoryResponse>> getPujariSubCategory(int id);
  Future<CategoryDetailModel> getCategoryDetail(int id);

  Future<OptionsModel> getAllOption();

  Future<List<PujariContent>> getFilteredPujari(DynamicJsonModel data);
}
