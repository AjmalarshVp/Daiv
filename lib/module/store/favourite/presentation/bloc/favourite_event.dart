part of 'favourite_bloc.dart';

sealed class FavouriteEvent {
  const FavouriteEvent();
}

class GetFavourites extends FavouriteEvent {}

class AddFavourite extends FavouriteEvent {
  final int productId;

  AddFavourite({required this.productId});
}

class DeleteFavourite extends FavouriteEvent {
  final int productId;
  final bool getFavourite;

  DeleteFavourite({required this.productId, required this.getFavourite});
}

class NotifyFavouriteDeleted extends FavouriteEvent {
  final int productId;

  NotifyFavouriteDeleted({required this.productId});
}

class NotifyFavouriteAdded extends FavouriteEvent {
  final int productId;

  NotifyFavouriteAdded({required this.productId});
}
