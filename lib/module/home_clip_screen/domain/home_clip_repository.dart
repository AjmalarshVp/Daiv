import 'package:daiv/core/network/network_service.dart';

import 'package:daiv/module/home_screen/data/home_screen_reel.dart';

import 'package:daiv/utils/constants/api_end_points.dart';

import 'ihome_clip_repository.dart';

final class HomeClipRepository implements IHomeClipRepository {
  final _networkService = NetworkService();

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

  @override
  Future<bool> interactWithReel({
    required int reelsId,
    bool? isLiked,
    bool? isShared,
  }) async {
    final res = await _networkService.post(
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
}
