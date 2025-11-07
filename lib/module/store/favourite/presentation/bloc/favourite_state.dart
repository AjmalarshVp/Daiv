part of 'favourite_bloc.dart';

sealed class FavouriteState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends FavouriteState {}

class Favourites extends FavouriteState {
  final ProductListModel data;

  Favourites({required this.data});

  @override
  List<Object> get props => [Random().nextDouble()];
}

class FavouriteAdded extends FavouriteState {
  final int productId;
  final bool isAdded;

  FavouriteAdded({required this.productId, required this.isAdded});

  @override
  List<Object> get props => [productId];
}

class FavouriteDeleted extends FavouriteState {
  final int productId;

  FavouriteDeleted({required this.productId});

  @override
  List<Object> get props => [productId];
}

class FavouriteError extends FavouriteState {
  final String errorMessage;

  FavouriteError({required this.errorMessage});
}

class LoadingState extends FavouriteState {}
