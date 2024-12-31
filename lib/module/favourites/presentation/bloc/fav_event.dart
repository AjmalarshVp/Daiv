part of 'fav_bloc.dart';

sealed class FavEvent {
  const FavEvent();
}

class GetFavVideos extends FavEvent {
  GetFavVideos();
}
