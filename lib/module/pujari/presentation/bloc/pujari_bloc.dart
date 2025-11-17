import 'dart:math';

import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/pujari/data/model/booking_model.dart'
    show BookingRequest;
import 'package:daiv/module/pujari/data/model/category_detail_model.dart';
import 'package:daiv/module/pujari/data/model/category_model.dart';
import 'package:daiv/module/pujari/data/model/filter_json_model.dart';
import 'package:daiv/module/pujari/data/model/filtered_pujari_model.dart';
import 'package:daiv/module/pujari/data/model/get_pujari_cart.dart'
    show GetPujariCart;
import 'package:daiv/module/pujari/data/model/option_model.dart';
import 'package:daiv/module/pujari/data/model/sub_category_model.dart';
import 'package:daiv/module/pujari/domain/pujari_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../store/cart/data/model/order_model.dart';
import '../../../store/cart/data/model/payment_verify_model.dart';
import '../../data/model/booking_pooja.dart';

part 'pujari_event.dart';

part 'pujari_state.dart';

class PujariBloc extends Bloc<PujariEvent, PujariState> {
  late PujariRepo repository;

  PujariBloc(this.repository) : super(PujariInitial()) {
    on<GetAllPujariCategory>(_getAllPujariCategory);
    on<GetPujariSubCategory>(_getPujariSubCategory);
    on<GetSubCategoryDetail>(_getSubCategoryDetail);
    on<GetAllOptions>(_getAllOptions);
    on<GetFilteredPujari>(_getFilteredPujari);
    on<AddToPujariCart>(_addToPujariCart);
    on<BookingPujaEvent>(_bookingPuja);
    on<PujariFavOnTap>(_favOnTap);
    on<PujaFavOnTap>(_pujaOnTap);
    on<VerifyPaymentEventPuja>(_verifyPaymentEvent);
  }

  _getAllPujariCategory(
      GetAllPujariCategory event, Emitter<PujariState> emit) async {
    List<Response> data = await repository.getAllPujariCategory();
    emit(PujariCategoryState(data: data));
  }

  _getPujariSubCategory(
      GetPujariSubCategory event, Emitter<PujariState> emit) async {
    List<SubCategoryResponse> data =
        await repository.getPujariSubCategory(event.id);
    emit(PujariSubCategoryState(data: data));
  }

  _getSubCategoryDetail(
      GetSubCategoryDetail event, Emitter<PujariState> emit) async {
    CategoryDetailModel data = await repository.getCategoryDetail(event.id);
    emit(SubCategoryDetailState(data: data));
  }

  _getAllOptions(GetAllOptions event, Emitter<PujariState> emit) async {
    OptionsModel data = await repository.getAllOption();
    emit(OptionsState(data: data));
  }

  _getFilteredPujari(GetFilteredPujari event, Emitter<PujariState> emit) async {
    FilterJsonModel model = FilterJsonModel();
    // model.addField('caste', event.caste);
    model.addField('state', event.state);
    model.addField('pujaMode', event.mode);
    model.addField('subCategoryId', event.subCategoryId);
    model.addField('size', 100);

    print("..........calling...........");
    print("..........calling...........");
    print("..........calling...........");
    print("..........calling...........");

    List<PujariContent> data = await repository.getFilteredPujari(model);
    emit(FilteredPujariState(data: data));
  }

  _addToPujariCart(AddToPujariCart event, Emitter<PujariState> emit) async {
    try {
      emit(BookingLoading());
      GetPujariCart data = await repository.addToPujariCart(event.requestModel);
      emit(GetCartItemsCart(data: data));
    } catch (e) {
      emit(BookingPujariErrorState(error: e.toString()));
    }
  }

  _bookingPuja(BookingPujaEvent event, Emitter<PujariState> emit) async {
    try {
      final GetPujariCart data =
          await repository.bookingPooja(event.bookingPuja);
      emit(BookingPujaSuccessState(data: data));
    } on NetworkResponseModel catch (e) {
      print("......error");
      emit(BookingPujariErrorState(error: e.message));
    }
  }

  _favOnTap(PujariFavOnTap event, Emitter<PujariState> emit) async {
    bool data = await repository.addToFav(event.purohitId);
  }

  _pujaOnTap(PujaFavOnTap event, Emitter<PujariState> emit) async {
    emit(PujaFavLoading());
    try {
      bool data = await repository.addToFavPuja(event.pujaId);
      print("calling.....$data");
      emit(PujaFavAddedState(isAdded: data));
      print("ys");
    } on NetworkResponseModel catch (e) {}
  }

  _initiatePayment(InitiatePaymentPuja event, emit) async {
    try {
      PymnetOrderDetailsModel res = await repository.initiatePayment(
          event.id, event.hundiAmount ?? 0, event.mudraUsed);
      emit(PaymentSessionPuja(data: res));
    } catch (e) {
      emit(PaymentErrorPujaState(data: e.toString()));
    }
  }

  _verifyPaymentEvent(VerifyPaymentEventPuja event, emit) async {
    try {
      PaymentVerifyModel res = await repository.verifyPayment(event.id);
      emit(PaymentVerificationPujaState(data: res));
    } catch (e) {
      emit(PaymentErrorPujaState(data: e.toString()));
    }
  }
}
