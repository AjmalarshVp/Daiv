import 'package:daiv/module/profile/data/model/other_profile_reels_model.dart';
import 'package:daiv/module/reels/data/model/add_reel_model.dart';
import 'package:daiv/module/reels/data/model/my_reels_model.dart';
import 'package:daiv/module/reels/data/model/reels_model.dart';

abstract class ReelApi {
  Future<bool> addReel(AddReelModel data);

  Future<MyReelsModel> getMyReels();

  Future<ReelsModel> getReels();

  Future<bool> deleteReel(int id);

  Future<bool> follow(int id);
  Future<bool> interactWithReel({
    required int reelsId,
    bool isLiked,
    bool isShared,
  });
  Future<OtherProfileReelsModel> getOtherUserReels(int userId);
}
