import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/profile/data/model/other_profile_reels_model.dart';
import 'package:daiv/module/reels/data/model/add_reel_model.dart';
import 'package:daiv/module/reels/data/model/my_reels_model.dart';
import 'package:daiv/module/reels/data/model/reels_model.dart';
import 'package:daiv/module/reels/domain/repositories/reel_repository.dart';
import 'package:daiv/utils/constants/api_end_points.dart';
import 'package:dio/dio.dart';

class ReelApiImpl extends ReelApi {
  final NetworkService networkService = NetworkService();

  @override
  Future<bool> addReel(AddReelModel data) async {
    FormData formData = await data.toFormData();

    NetworkResponseModel response = await networkService.post(
        endpoint: ApiEndPoints.addReels, formData: formData);

    if (response.error) {
      throw response;
    }

    return true;
  }

  @override
  Future<MyReelsModel> getMyReels() async {
    NetworkResponseModel response =
        await networkService.get(endpoint: ApiEndPoints.getMyReels);

    if (response.error) {
      throw response;
    }
    return MyReelsModel.fromJson(response.body);
  }

  @override
  Future<ReelsModel> getReels() async {
    NetworkResponseModel response = await networkService.get(
      endpoint: ApiEndPoints.getReels,
      queryParameters: {'page': 0, 'size': 2000},
    );

    if (response.error) {
      throw response;
    }
    return ReelsModel.fromJson(response.body);
  }

  @override
  Future<bool> deleteReel(int id) async {
    NetworkResponseModel response =
        await networkService.delete(endpoint: ApiEndPoints.deleteReels(id));

    if (response.error) {
      throw response;
    }
    return true;
  }

  @override
  Future<bool> follow(int id) async {
    try {
      NetworkResponseModel response = await networkService.put(
        endpoint: ApiEndPoints.followUnFollow,
        queryParameters: {
          'followingId': id,
        },
      );

      if (response.error) {
        throw response;
      }
      if (response.code == 200) {
        return response.body;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> interactWithReel({
    required int reelsId,
    bool? isLiked,
    bool? isShared,
  }) async {
    final res = await networkService.post(
      endpoint: ApiEndPoints.interactWithReel,
      data: {
        "reelsId": reelsId,
        "isLiked": isLiked,
        "isShared": isShared,
        "shareFrequency": 0,
        "watchFrequency": 0,
        "watchDuration": 0
      },
    );
    return res.code == 200 || res.code == 201;
  }

  @override
  Future<OtherProfileReelsModel> getOtherUserReels(int userId) async {
    NetworkResponseModel response = await networkService.get(
      endpoint: ApiEndPoints.getOtherUserReels.replaceFirst('{targetUserId}', userId.toString()),
    );

    if (response.error) {
      throw response;
    }
    return OtherProfileReelsModel.fromJson(response.body);
  }
}
