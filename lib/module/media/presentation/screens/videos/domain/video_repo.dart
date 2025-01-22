import 'package:daiv/module/media/presentation/screens/videos/model/get_category_model.dart';
import 'package:daiv/module/media/presentation/screens/videos/model/recently_played_model.dart';
import 'package:daiv/module/media/presentation/screens/videos/model/video_by_category_model.dart';

abstract class VideoRepo {
  Future<List<VideoCategoryModel>> getAllCategory();
  Future<List<VideoContent>> getVideoByCategoryId(String id);
  Future<List<VideoContent>> getAllTrendingVideo();
  Future<List<RecentlyPlayedContent>> getAllRecentVideo();
  Future<bool> postForRecentVideo(int id);
  Future<bool> putForFavVideo(String id);
}
