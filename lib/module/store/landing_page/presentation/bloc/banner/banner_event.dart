part of 'banner_bloc.dart';

sealed class BannerEvent {
  const BannerEvent();
}

class GetBanner extends BannerEvent {}
class GetSamaGri extends BannerEvent {}
class GetPurohit extends BannerEvent {}
