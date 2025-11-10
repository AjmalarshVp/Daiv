import 'dart:math';

import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/store/favourite/data/model/favourite_model.dart';
import 'package:daiv/module/store/favourite/domain/repositories/favourite_api.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../products/data/model/products_model.dart';


part 'favourite_event.dart';

part 'favourite_state.dart';

class FavouriteBloc extends Bloc<FavouriteEvent, FavouriteState> {
  final FavouriteApi favouriteApi;
  late ProductListModel _response;

  FavouriteBloc({required this.favouriteApi}) : super(InitialState()) {
    on<GetFavourites>(_getFavourites);
    on<AddFavourite>(_addFavourite);
    on<DeleteFavourite>(_deleteFavourite);
    on<NotifyFavouriteDeleted>(_notifyFavouriteDeleted);
    on<NotifyFavouriteAdded>(_notifyFavouriteAdded);
  }

  void _getFavourites(GetFavourites event, Emitter<FavouriteState> emit) async {
    try {
      _response = await favouriteApi.getFavourites();
      emit(Favourites(data: _response));
    } on NetworkResponseModel catch (e) {
      emit(FavouriteError(errorMessage: e.message));
    }
  }

  void _addFavourite(AddFavourite event, Emitter<FavouriteState> emit) async {
    try {
      emit(LoadingState());
      bool isAdded =
          await favouriteApi.addFavourite(event.productId, event.productType);
      emit(FavouriteAdded(
        productId: event.productId,
        isAdded: isAdded,
      ));
    } on NetworkResponseModel catch (e) {
      emit(FavouriteError(errorMessage: e.message));
    }
  }

  // void _addFavourite(AddFavourite event, Emitter<FavouriteState> emit) async {
  //   try {
  //     emit(LoadingState());
  //     final message = await favouriteApi.addFavourite(event.productId, event.productType);
  //     if (message.contains("Added to favourites")) {
  //       emit(FavouriteAdded(productId: event.productId));
  //     } else if (message.contains("removed from favourites")) {
  //       emit(FavouriteRemoved(productId: event.productId));
  //     } else {
  //       emit(FavouriteError(errorMessage: "Unknown response"));
  //     }
  //   } on NetworkResponseModel catch (e) {
  //     emit(FavouriteError(errorMessage: e.message));
  //   }
  // }

  void _deleteFavourite(
      DeleteFavourite event, Emitter<FavouriteState> emit) async {
    try {
      await favouriteApi.deleteFavourite(event.productId);
      if (event.getFavourite) {
        _response.content?.removeWhere((p) => p.productId == event.productId);
        emit(FavouriteDeleted(productId: event.productId));
        emit(Favourites(data: _response));
      } else {
        emit(FavouriteDeleted(productId: event.productId));
      }
    } on NetworkResponseModel catch (e) {
      emit(FavouriteError(errorMessage: e.message));
    }
  }

  void _notifyFavouriteDeleted(
      NotifyFavouriteDeleted event, Emitter<FavouriteState> emit) async {
    emit(FavouriteDeleted(productId: event.productId));
  }

  void _notifyFavouriteAdded(
      NotifyFavouriteAdded event, Emitter<FavouriteState> emit) async {
    // emit(FavouriteAdded(productId: event.productId));
  }
}
