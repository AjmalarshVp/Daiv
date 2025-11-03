part of 'banner_bloc.dart';

sealed class BannerState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends BannerState {}

class Banners extends BannerState {
  final List<CBanner> banners;

  Banners({required this.banners});
}

class BannerError extends BannerState {
  final String errorMessage;

  BannerError({required this.errorMessage});
}

class SamaGriList extends BannerState {
  final List<ProductCategory>? productCategories;

  SamaGriList({required this.productCategories});
}

class SamaGriListError extends BannerState {
  final String errorMessage;

  SamaGriListError({required this.errorMessage});
}

class PurohitCategoryList extends BannerState {
  final List<PurohitCategoryData>? purohitCategories;

  PurohitCategoryList({required this.purohitCategories});
}
