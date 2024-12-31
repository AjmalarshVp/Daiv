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

class LikeUnLikeMusics extends FavEvent {
  final int id;
  LikeUnLikeMusics({required this.id});
}
