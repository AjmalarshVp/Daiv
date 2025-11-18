part of 'banner_bloc.dart';

sealed class BannerEvent {
  const BannerEvent();
}

class GetBanner extends BannerEvent {
  final String screenName;

  GetBanner({required this.screenName});
}

class GetSamaGri extends BannerEvent {}

class GetPurohit extends BannerEvent {}
