part of 'fav_bloc.dart';

sealed class FavState extends Equatable {
  @override
  List<Object> get props => [];
}

class FavInitial extends FavState {}

class FavVideosState extends FavState {
  final List<FavVideo> data;
  FavVideosState({required this.data});
}

class FavMusicsState extends FavState {
  final List<MusicContent> data;
  FavMusicsState({required this.data});
}

class MusicsLikeState extends FavState {
  final bool data;
  MusicsLikeState({required this.data});
}
