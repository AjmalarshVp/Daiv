import 'package:daiv/module/favourites/data/music_model.dart';
import 'package:daiv/module/favourites/data/video_model.dart';

abstract class FavRepo {
  Future<List<FavVideo>> getAllFavVideo();
  Future<List<MusicContent>> getAllFavMusic();
  Future<bool> likeMusic(int id);
}
