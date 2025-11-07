part of 'pujari_bloc.dart';

sealed class PujariState extends Equatable {
  @override
  List<Object> get props => [];
}

class PujariInitial extends PujariState {}

class PujariCategoryState extends PujariState {
  final List<Response> data;

  PujariCategoryState({required this.data});
}

class PujariSubCategoryState extends PujariState {
  final List<SubCategoryResponse> data;

  PujariSubCategoryState({required this.data});
}

class SubCategoryDetailState extends PujariState {
  final CategoryDetailModel data;

  SubCategoryDetailState({required this.data});
}

class OptionsState extends PujariState {
  final OptionsModel data;

  OptionsState({required this.data});
}

class FilteredPujariState extends PujariState {
  final List<PujariContent> data;

  FilteredPujariState({required this.data});
}

class GetCartItemsCart extends PujariState {
  final GetPujariCart data;

  GetCartItemsCart({required this.data});
}

class BookingPujaSuccessState extends PujariState {
  final GetPujariCart data;

  BookingPujaSuccessState({required this.data});

  @override
  List<Object> get props => [Random().nextDouble()];
}

class PujaFavAddedState extends PujariState {
  final bool isAdded;

  PujaFavAddedState({required this.isAdded});
}

class PujaFavLoading extends PujariState {}

class BookingLoading extends PujariState {}

class PaymentSessionPuja extends PujariState {
  final PymnetOrderDetailsModel data;

  PaymentSessionPuja({required this.data});
}

class PaymentErrorPujaState extends PujariState {
  final String data;

  PaymentErrorPujaState({required this.data});
}

class PaymentVerificationPujaState extends PujariState {
  final PaymentVerifyModel data;

  PaymentVerificationPujaState({required this.data});

  @override
  List<Object> get props => [Random().nextDouble()];
}

class BookingPujariErrorState extends PujariState {
  final String error;

  BookingPujariErrorState({required this.error});
}
