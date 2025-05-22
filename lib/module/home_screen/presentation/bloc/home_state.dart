part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class BannerState extends HomeState {
  List<HomeBanner> banner;

  BannerState({required this.banner});
}

final class BannerLoading extends HomeState {}
final class HomeErrorState extends HomeState {}

final class CreateYourDaivMandirState extends HomeState{
  CreateYourMandirModel madir;
  CreateYourDaivMandirState(this.madir);
}

final class CreateDaivMandirErrorState extends HomeState{}