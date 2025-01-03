import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/store/landing_page/data/model/banners_model.dart';
import 'package:daiv/module/store/landing_page/domain/repository/store_landing_page_api.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'banner_event.dart';
part 'banner_state.dart';

class BannerBloc extends Bloc<BannerEvent, BannerState> {
  final StoreLandingApi storeLandingApi;

  BannerBloc({required this.storeLandingApi}) : super(InitialState()) {
    on<GetBanner>(_getBanners);
  }

  void _getBanners(GetBanner event, Emitter<BannerState> emit) async {
    try {
      BannersModel response = await storeLandingApi.getBanners();
      if (response.banners.isNotEmpty) {
        emit(Banners(data: response));
      }
    } on NetworkResponseModel catch (e) {
      emit(BannerError(errorMessage: e.message));
    }
  }
}
