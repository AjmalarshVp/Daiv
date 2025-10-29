import 'package:daiv/module/store/landing_page/data/model/banners_model.dart';
import 'package:daiv/module/store/landing_page/data/model/purohit_category_model.dart';
import 'package:daiv/module/store/landing_page/data/model/samagiri_model.dart';

abstract class StoreLandingApi {
  Future< List<CBanner>> getBanners(String screenName);
  Future<SamagriLandingPage> getSamaGri();
  Future<PurohitCategory> getPurohitCategory();
}
