import 'package:daiv/module/favourites/data/video_model.dart';

abstract class FavRepo {
  Future<List<FavVideo>> getAllFavVideo();
}
