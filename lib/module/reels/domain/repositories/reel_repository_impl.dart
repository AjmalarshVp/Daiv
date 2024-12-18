import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/reels/data/model/add_reel.dart';
import 'package:daiv/module/reels/data/model/reels.dart';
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
  Future<ReelsModel> getReels() async {
    NetworkResponseModel response =
        await networkService.get(endpoint: ApiEndPoints.getReels);

    if (response.error) {
      throw response;
    }
    return ReelsModel.fromJson(response.body);
  }
}
