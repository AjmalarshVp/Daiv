part of 'home_bloc.dart';

// @immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class BannerHomeState extends HomeState {
  List<HomeBanner> banner;

  BannerHomeState({required this.banner});
}

final class BannerLoading extends HomeState {}

final class HomeErrorState extends HomeState {}

final class CreateYourDaivMandirState extends HomeState {
  CreateYourMandirModel madir;

  CreateYourDaivMandirState(this.madir);
}

final class GetHomePujaList extends HomeState {
  final List<HomeScreenPujaList> data;

  GetHomePujaList({required this.data});
}

final class GetHomePujaDetails extends HomeState {
  final HomePujaDetailsModel data;

  GetHomePujaDetails({required this.data});
}

final class CreateDaivMandirErrorState extends HomeState {}

final class GetHomePujaListError extends HomeState {}

final class HomeBookingPujaSuccessState extends HomeState {
  final HomePujaBookModel data;

  HomeBookingPujaSuccessState({required this.data});
}

final class BookingPujaErrorState extends HomeState {}

final class PaymentErrorHomePujaState extends HomeState {
  final String data;
  PaymentErrorHomePujaState({required this.data});
}

final class PaymentVerificationHomePujaState extends HomeState {
  final PaymentVerifyModel data;

  PaymentVerificationHomePujaState({required this.data});
}
