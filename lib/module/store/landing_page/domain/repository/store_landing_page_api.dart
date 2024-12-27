import 'package:daiv/module/store/landing_page/data/model/banners_model.dart';

abstract class StoreLandingApi {
  Future<BannersModel> getBanners();
}
