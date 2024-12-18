import 'package:daiv/module/reels/data/model/add_reel.dart';
import 'package:daiv/module/reels/data/model/reels.dart';

abstract class ReelApi {
  Future<bool> addReel(AddReelModel data);
  Future<ReelsModel> getReels();
}
