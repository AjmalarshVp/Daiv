import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/favourites/data/video_model.dart';
import 'package:daiv/module/favourites/domain/fav_repo.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

class FavRepoImpl extends FavRepo {
  final NetworkService _service = NetworkService();
  @override
  Future<List<FavVideo>> getAllFavVideo() async {
    try {
      NetworkResponseModel response = await _service.get(
        endpoint: ApiEndPoints.getFavVideos,
        queryParameters: {
          'size': 100,
        },
      );
      if (response.error) {
        throw response;
      }
      FavVideoModel model = FavVideoModel.fromJson(response.body);
      return model.content;
    } catch (e) {
      return [];
    }
  }
}
