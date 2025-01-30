import 'package:daiv/module/favourites/data/book_model.dart';
import 'package:daiv/module/favourites/data/music_model.dart';
import 'package:daiv/module/favourites/data/temple_model.dart';
import 'package:daiv/module/favourites/data/video_model.dart';

abstract class FavRepo {
  Future<List<FavVideo>> getAllFavVideo();

  Future<List<MusicContent>> getAllFavMusic();

  Future<List<FavouriteBook>> getAllFavBook();

  Future<List<FavTemple>> getAllFavTemple();

  Future<bool> likeMusic(int id);

  Future<bool> likeBook(int id);

  Future<bool> likeVideo(int id);

  Future<bool> likeTemple(int id);
}
