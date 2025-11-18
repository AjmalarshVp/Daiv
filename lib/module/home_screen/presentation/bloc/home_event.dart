part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

class GetHomeBanner extends HomeEvent {}

class GetCreateDaivMandirBannerEvent extends HomeEvent {}

class GetPujaList extends HomeEvent {}

class GetPujaDetailsById extends HomeEvent {
  final int id;

  GetPujaDetailsById({required this.id});
}

class BookPoojaEvent extends HomeEvent {
  final String pujaType;
  final int pujaId;
  List<DaivCheckoutModel> addresses;
  final int addressId;

  BookPoojaEvent(
      {required this.pujaType,
      required this.pujaId,
      required this.addresses,
      required this.addressId});
}

class VerifyPaymentHomePujaEvent extends HomeEvent {
  final String id;

  VerifyPaymentHomePujaEvent({required this.id});
}
