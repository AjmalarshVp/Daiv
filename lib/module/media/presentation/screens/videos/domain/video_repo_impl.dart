import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/language/domain/use_case.dart';
import 'package:daiv/module/media/presentation/screens/videos/domain/video_repo.dart';
import 'package:daiv/module/media/presentation/screens/videos/model/Fav_model.dart';
import 'package:daiv/module/media/presentation/screens/videos/model/get_category_model.dart';
import 'package:daiv/module/media/presentation/screens/videos/model/recently_played_model.dart';
import 'package:daiv/module/media/presentation/screens/videos/model/trending_video_model.dart';
import 'package:daiv/module/media/presentation/screens/videos/model/video_by_category_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

class VideoRepoImpl extends VideoRepo {
  final NetworkService _networkService = NetworkService();

  @override
  Future<List<VideoCategoryModel>> getAllCategory() async {
    try {
      String lang = await LanguageUseCase().checkIfThereAnyLocale();
      NetworkResponseModel responseModel = await _networkService
          .get(endpoint: ApiEndPoints.getAllVideoCategory, queryParameters: {
        'page': 0,
        'size': 100,
        'languageCode': lang,
      });

      if (responseModel.error) {
        throw responseModel;
      }
      GetCategoryModel model = GetCategoryModel.fromJson(responseModel.body);
      return model.content;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<VideoContent>> getVideoByCategoryId(String id) async {
    try {
      String lang = await LanguageUseCase().checkIfThereAnyLocale();

      NetworkResponseModel responseModel = await _networkService.get(
          endpoint: "video/category/id",
          // !AuthService.isLoggedIn
          //     ?
          // "video/category/id"
          // : ApiEndPoints.getCategoryVideos(id),
          queryParameters: {
            "categoryId": id,
            // 'page': 0,
            'size': 1000,
            'languageCode': lang,
          });

      if (responseModel.error) {
        throw responseModel;
      }
      // VideoByCategoryModel videoByCategoryModel =
      //     VideoByCategoryModel.fromJson(responseModel.body);
      // return videoByCategoryModel.content;
      final videoByCategoryModel =
      VideoByCategoryModel.fromJson(responseModel.body);

      return videoByCategoryModel.content;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<VideoContent>> getAllTrendingVideo() async {
    try {
      String lang = await LanguageUseCase().checkIfThereAnyLocale();

      NetworkResponseModel responseModel = await _networkService
          .get(endpoint: ApiEndPoints.getAllTrendingVideo, queryParameters: {
        'page': 0,
        'size': 100,
        'languageCode': lang,
      });
      if (responseModel.error) {
        throw responseModel;
      }
      TrendingVideoModel trendingVideoModel =
          TrendingVideoModel.fromJson(responseModel.body);
      return trendingVideoModel.content;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<RecentlyPlayedContent>> getAllRecentVideo() async {
    try {
      String lang = await LanguageUseCase().checkIfThereAnyLocale();

      NetworkResponseModel responseModel = await _networkService
          .get(endpoint: ApiEndPoints.getRecentlyPlayed, queryParameters: {
        'page': 0,
        'size': 100,
        'languageCode': lang,
      });
      if (responseModel.error) {
        throw responseModel;
      }
      RecentlyPlayedModel recentlyPlayedModel =
          RecentlyPlayedModel.fromJson(responseModel.body);
      return recentlyPlayedModel.content;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<bool> postForRecentVideo(int id) async {
    try {
      NetworkResponseModel responseModel = await _networkService.post(
          endpoint: ApiEndPoints.postRecent, queryParameters: {'videoId': id});
      if (responseModel.error) {
        throw responseModel;
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> putForFavVideo(String id) async {
    try {
      NetworkResponseModel responseModel = await _networkService.put(
          endpoint: ApiEndPoints.putFavVideo, queryParameters: {'videoId': id});
      if (responseModel.error) {
        throw responseModel;
      }
      FavModel result = FavModel.fromJson(responseModel.body);
      return result.success;
    } catch (e) {
      return false;
    }
  }
}
