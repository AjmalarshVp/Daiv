import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:daiv/module/book_screen/data/book_continue_read_model.dart';
import 'package:daiv/module/home_screen/data/CreateYourMandirModel.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';
import 'package:daiv/module/home_screen/data/home_puja_list.dart';
import 'package:daiv/module/home_screen/data/home_screen_reel.dart';
import 'package:daiv/module/home_screen/domain/ihome_repository.dart';
import 'package:daiv/module/home_screen/presentation/screen/add_daiv_details_screen.dart';
import 'package:meta/meta.dart';

import '../../../store/cart/data/model/payment_verify_model.dart';
import '../../data/book_puja_model.dart';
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
    on<BookPoojaEvent>(bookPooja);
    on<VerifyPaymentHomePujaEvent>(_verifyPaymentEvent);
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
      return emit(GetHomePujaDetails(data: content));
    } catch (e) {
      return emit(GetHomePujaListError());
    }
  }

  Future<void> bookPooja(BookPoojaEvent event, Emitter<HomeState> emit) async {
    try {
      HomePujaBookModel content = await repository.bookPuja(
          event.pujaId, event.pujaType, event.addresses, event.addressId);
      return emit(HomeBookingPujaSuccessState(data: content));
    } catch (e) {
      return emit(BookingPujaErrorState());
    }
  }

  _verifyPaymentEvent(VerifyPaymentHomePujaEvent event, emit) async {
    try {
      PaymentVerifyModel res = await repository.verifyPayment(event.id);
      emit(PaymentVerificationHomePujaState(data: res));
    } catch (e) {
      emit(PaymentErrorHomePujaState(data: e.toString()));
    }
  }
}
