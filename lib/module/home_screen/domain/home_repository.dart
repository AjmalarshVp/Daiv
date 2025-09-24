import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/home_screen/data/CreateYourMandirModel.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';
import 'package:daiv/module/home_screen/data/home_screen_reel.dart';
import 'package:daiv/module/home_screen/domain/ihome_repository.dart';
import 'package:daiv/module/language/domain/use_case.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

final class HomeRepository implements IHomeRepository {
  final _networkService = NetworkService();

  @override
  Future<List<HomeBanner>> getBanner() async {
    String lang = await LanguageUseCase().checkIfThereAnyLocale();

    final res = await _networkService
        .get(endpoint: ApiEndPoints.homeBanner, queryParameters: {
      'languageCode': lang,
    });
    if (res.error) {
      throw res;
    }

    HomeBannerModel quizModel = HomeBannerModel.fromJson(
      res.body,
    );
    return quizModel.banners ?? [];
  }

  Future<CreateYourMandirModel> getYourTempleBanner() async {
    // String lang = await LanguageUseCase().checkIfThereAnyLocale();
    final res = await _networkService.get(
        endpoint: ApiEndPoints.createYourMandirBanner);
    if (res.error) {
      throw res;
    }
    return CreateYourMandirModel.fromJson(res.body);
  }

  @override
  Future<List<HomeScreeReelData>> getHomeScreenReel() async {
    final res =
        await _networkService.get(endpoint: ApiEndPoints.howeScreenReel);
    if (res.error) {
      throw res;
    }
    final data = HomeScreenReel.fromJson(res.body);
    return data.content ?? [];
  }
}
