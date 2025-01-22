part of 'banner_bloc.dart';

sealed class BannerState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends BannerState {}

class Banners extends BannerState {
  final BannersModel data;

  Banners({required this.data});
}

class BannerError extends BannerState {
  final String errorMessage;

  BannerError({required this.errorMessage});
}
