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
