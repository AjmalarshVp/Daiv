part of 'fav_bloc.dart';

sealed class FavEvent {
  const FavEvent();
}

class GetFavVideos extends FavEvent {
  GetFavVideos();
}

class GetFavMusics extends FavEvent {
  GetFavMusics();
}

class GetFavBooks extends FavEvent {
  GetFavBooks();
}

class GetFavTemples extends FavEvent {
  GetFavTemples();
}

class LikeUnLikeMusics extends FavEvent {
  final int id;

  LikeUnLikeMusics({required this.id});
}

class LikeUnLikeBook extends FavEvent {
  final int id;

  LikeUnLikeBook({required this.id});
}

class LikeUnLikeVideo extends FavEvent {
  final int id;

  LikeUnLikeVideo({required this.id});
}
class LikeUnLikeTemple extends FavEvent {
  final int id;

  LikeUnLikeTemple({required this.id});
}


