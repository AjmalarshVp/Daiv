import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/store/landing_page/data/model/banners_model.dart';
import 'package:daiv/module/store/landing_page/data/model/purohit_category_model.dart';
import 'package:daiv/module/store/landing_page/data/model/samagiri_model.dart';
import 'package:daiv/module/store/landing_page/domain/repository/store_landing_page_api.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

class StoreLandingApiImpl implements StoreLandingApi {
  final NetworkService networkService = NetworkService();

  @override
  Future<List<CBanner>> getBanners(String screenName) async {
    NetworkResponseModel response = await networkService.get(
        endpoint: ApiEndPoints.commonBanner,
        queryParameters: {"screenName": screenName});
    if (response.error) {
      throw response;
    }

    CommonBanner banner = CommonBanner.fromJson(response.body);
    return banner.banners ?? [];
  }

  @override
  Future<SamagriLandingPage> getSamaGri() async {
    NetworkResponseModel response = await networkService.get(
      endpoint: ApiEndPoints.getSamaGriLp,
    );
    if (response.error) {
      throw response;
    }

    return SamagriLandingPage.fromJson(response.body);
  }

  @override
  Future<PurohitCategory> getPurohitCategory() async {
    NetworkResponseModel response = await networkService.get(
      endpoint: ApiEndPoints.getPurohitLp,
    );
    if (response.error) {
      throw response;
    }

    return PurohitCategory.fromJson(response.body);
  }
}
