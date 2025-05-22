part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

class GetBanner extends HomeEvent {}
class GetCreateDaivMandirBannerEvent extends HomeEvent{}