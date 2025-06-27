part of 'favourite_bloc.dart';

sealed class FavouriteEvent {
  const FavouriteEvent();
}

class GetFavourites extends FavouriteEvent {}

class AddFavourite extends FavouriteEvent {
  final int productId;
  String productType;
  final List<int>? favProductIds;


  AddFavourite({required this.productId,required this.productType,this.favProductIds});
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
