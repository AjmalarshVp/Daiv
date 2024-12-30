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
