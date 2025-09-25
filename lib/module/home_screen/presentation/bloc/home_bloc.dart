import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:daiv/module/home_screen/data/CreateYourMandirModel.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';
import 'package:daiv/module/home_screen/data/home_puja_list.dart';
import 'package:daiv/module/home_screen/data/home_screen_reel.dart';
import 'package:daiv/module/home_screen/domain/ihome_repository.dart';
import 'package:meta/meta.dart';

import '../../data/home_puja_details_model.dart';

part 'home_event.dart';

part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final IHomeRepository repository;

  HomeBloc(this.repository) : super(HomeInitial()) {
    on<GetHomeBanner>(_getBanner);
    on<GetCreateDaivMandirBannerEvent>(_getCreateDaivMandirBannerEvent);
    on<GetPujaList>(_getHomeScreenPuja);
    on<GetPujaDetailsById>(_getPujaDetailsById);
  }

  _getBanner(GetHomeBanner event, emit) async {
    emit(BannerLoading());
    try {
      final res = await repository.getBanner();
      return emit(BannerHomeState(banner: res));
    } catch (e) {
      return emit(HomeErrorState());
    }
  }

  Future<void> _getCreateDaivMandirBannerEvent(
      GetCreateDaivMandirBannerEvent event, Emitter<HomeState> emit) async {
    try {
      final res = await repository.getYourTempleBanner();
      return emit(CreateYourDaivMandirState(res));
    } catch (e) {
      return emit(CreateDaivMandirErrorState());
    }
  }

  Future<void> _getHomeScreenPuja(
      GetPujaList event, Emitter<HomeState> emit) async {
    try {
      List<HomeScreenPujaList> content = await repository.getPujaList();
      return emit(GetHomePujaList(data: content));
    } catch (e) {
      return emit(GetHomePujaListError());
    }
  }

  Future<void> _getPujaDetailsById(
      GetPujaDetailsById event, Emitter<HomeState> emit) async {
    try {
      HomePujaDetailsModel content =
          await repository.getPujaDetailsById(event.id);

      print("..........detiala............${content.pujaTitle}");
      print("..........detiala............${content.pujaTitle}");
      print("..........detiala............${content.pujaTitle}");
      print("..........detiala............${content.pujaTitle}");
      print("..........detiala............${content.pujaTitle}");
      return emit(GetHomePujaDetails(data: content));
    } catch (e) {
      return emit(GetHomePujaListError());
    }
  }
}
