import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/favourites/data/book_model.dart';
import 'package:daiv/module/favourites/data/music_model.dart';
import 'package:daiv/module/favourites/data/temple_model.dart';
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

  @override
  Future<List<MusicContent>> getAllFavMusic() async {
    try {
      NetworkResponseModel response = await _service.get(
        endpoint: ApiEndPoints.getFavMusic,
        queryParameters: {
          'size': 100,
        },
      );
      if (response.error) {
        throw response;
      }
      FavMusicModel model = FavMusicModel.fromJson(response.body);
      return model.content;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<bool> likeMusic(int id) async {
    try {
      NetworkResponseModel response = await _service.post(
        endpoint: '${ApiEndPoints.likeMusic}$id',
      );
      if (response.error) {
        throw response;
      }
      return response.body;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<List<FavouriteBook>> getAllFavBook() async {
    try {
      NetworkResponseModel response = await _service.get(
        endpoint: ApiEndPoints.getFavBook,
        queryParameters: {
          'size': 100,
        },
      );
      if (response.error) {
        throw response;
      }
      FavBookModel model = FavBookModel.fromJson(response.body);
      return model.favourites;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<bool> likeBook(int id) async {
    try {
      NetworkResponseModel response = await _service
          .post(endpoint: ApiEndPoints.likeBook, queryParameters: {
        'bookId': id,
      });
      if (response.error) {
        throw response;
      }
      return response.body;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<List<FavTemple>> getAllFavTemple() async {
    try {
      NetworkResponseModel response = await _service.get(
        endpoint: ApiEndPoints.getFavTemple,
        queryParameters: {
          'size': 100,
        },
      );
      if (response.error) {
        throw response;
      }
      FavTempleModel model = FavTempleModel.fromJson(response.body);
      return model.content;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<bool> likeVideo(int id) async {
    try {
      NetworkResponseModel responseModel = await _service.put(
          endpoint: ApiEndPoints.putFavVideo, queryParameters: {'videoId': id});
      if (responseModel.error) {
        throw responseModel;
      }
      if (responseModel.code == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> likeTemple(int id) async {
    try {
      NetworkResponseModel responseModel = await _service.post(
          endpoint: ApiEndPoints.addTempleFav, queryParameters: {
        'templeId': id.toString(),
      },);
      if (responseModel.error) {
        throw responseModel;
      }
      if (responseModel.code == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }
}
