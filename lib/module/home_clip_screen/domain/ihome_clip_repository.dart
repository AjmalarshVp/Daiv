import 'package:daiv/module/home_screen/data/home_screen_reel.dart';

abstract interface class IHomeClipRepository {
  Future<List<HomeScreeReelData>> getHomeScreenReel();
  Future<bool> interactWithReel({
    required int reelsId,
    bool isLiked,
    bool isShared,
  });
}
