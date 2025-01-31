part of 'fav_bloc.dart';

sealed class FavState extends Equatable {
  @override
  List<Object> get props => [];
}

class FavInitial extends FavState {}

class FavVideosState extends FavState {
  final List<FavVideo> data;
  FavVideosState({required this.data});
  @override
  List<Object> get props => [data];
}

class FavMusicsState extends FavState {
  final List<MusicContent> data;
  FavMusicsState({required this.data});
  @override
  List<Object> get props => [data];
}

class FavBooksState extends FavState {
  final List<FavouriteBook> data;
  FavBooksState({required this.data});
  @override
  List<Object> get props => [data];
}

class FavTempleState extends FavState {
  final List<FavTemple> data;
  FavTempleState({required this.data});
  @override
  List<Object> get props => [data];
}

class MusicsLikeState extends FavState {
  final bool data;
  MusicsLikeState({required this.data});
}

class BookLikeState extends FavState {
  final bool data;
  BookLikeState({required this.data});
}
