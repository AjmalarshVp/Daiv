import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/store/landing_page/data/model/banners_model.dart';
import 'package:daiv/module/store/landing_page/data/model/purohit_category_model.dart';
import 'package:daiv/module/store/landing_page/data/model/samagiri_model.dart';
import 'package:daiv/module/store/landing_page/domain/repository/store_landing_page_api.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'banner_event.dart';

part 'banner_state.dart';

class BannerBloc extends Bloc<BannerEvent, BannerState> {
  final StoreLandingApi storeLandingApi;

  BannerBloc({required this.storeLandingApi}) : super(InitialState()) {
    on<GetBanner>(_getBanners);
    on<GetSamaGri>(_getSamagri);
    on<GetPurohit>(_getPurohit);
  }

  void _getBanners(GetBanner event, Emitter<BannerState> emit) async {
    try {
      List<CBanner> response =
          await storeLandingApi.getBanners(event.screenName);
      if (response.isNotEmpty) {
        emit(Banners(banners: response));
      } else {
        emit(Banners(banners: []));
      }
    } on NetworkResponseModel catch (e) {
      // Banners(banners: []);
      emit(BannerError(errorMessage: e.message));
    }
  }

  void _getSamagri(GetSamaGri event, Emitter<BannerState> emit) async {
    try {
      SamagriLandingPage response = await storeLandingApi.getSamaGri();
      if (response.productCategories != null) {
        emit(SamaGriList(productCategories: response.productCategories));
      }
    } on NetworkResponseModel catch (e) {
      emit(SamaGriListError(errorMessage: e.message));
    }
  }

  void _getPurohit(GetPurohit event, Emitter<BannerState> emit) async {
    try {
      PurohitCategory response = await storeLandingApi.getPurohitCategory();

      if (response.responses != null) {
        print(".......inside");
        emit(PurohitCategoryList(purohitCategories: response.responses));
      }
    } on NetworkResponseModel catch (e) {
      emit(SamaGriListError(errorMessage: e.message));
    }
  }
}
