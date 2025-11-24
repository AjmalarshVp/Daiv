import 'dart:async';
import 'dart:math';

import 'package:daiv/module/seva/data/all_deity_model.dart';
import 'package:daiv/module/seva/data/available_temple_item_model.dart';
import 'package:daiv/module/seva/data/book_seva_model.dart';
import 'package:daiv/module/seva/data/donation_model.dart';
import 'package:daiv/module/seva/data/explore_temple_data_with_all_item_model.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/data/seva_model.dart' as seva;
import 'package:daiv/module/seva/data/temple_data_by_diety_model.dart';
import 'package:daiv/module/seva/data/temple_with_donations_model.dart';
import 'package:daiv/module/seva/data/temple_with_prasadhams_model.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/data/time_slot_model.dart';
import 'package:daiv/module/seva/domain/i_seva_repository.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../store/cart/data/model/order_model.dart';
import '../../store/cart/data/model/payment_verify_model.dart';
import '../data/get_deiti_id.dart';
import '../data/get_temple_by_id.dart';
import '../data/my_donations_model.dart';
import '../data/seva_cart.dart';
import '../data/single_temple_community_info_model.dart';
import '../data/verify_payment_model.dart';

part 'seva_event.dart';

part 'seva_state.dart';

class SevaBloc extends Bloc<SevaEvent, SevaState> {
  // static final SevaBloc _instance = SevaBloc._internal();
  final ISevaRepository repository;

  SevaBloc(this.repository) : super(SevaInitial()) {
    on<ChangeButtonValue>(_onChangeButton);
    on<ProceedButton>(_onProceedButton);
    on<GetDataBasedOnType>(_getDataBasedOnType);
    on<GetTempleByItem>(_getTempleByItem);
    on<GetSevaByTempleEvent>(_getSevaByTempleEvent);
    on<GetAllDietyEvent>(_getAllPrasadhamEvent);
    on<GetPrasadhamByTempleEvent>(_getPrasadhamByTempleEvent);
    on<GetUserDonations>(_getAllDonationsEvent);
    on<OrderSevaEvent>(_orderSevaEvent);
    on<OrderPrasadhamEvent>(_orderPrasadhamEvent);
    on<GetDonationByTempleEvent>(_getDonationByTempleEvent);
    on<OrderDonationEvent>(_orderDonationEvent);
    on<GetAllExploreTempleEvent>(_getAllExploreTempleEvent);
    on<GetAllTempleItemsByTempleIdEvent>(_getAllTempleItemsByTempleIdEvent);
    on<GetSingleTempleCommunityInfoEvent>(
        _getSingleTempleCommunityInfoEvent); // <-- Add this line

    on<GetAllDeitiesEvent>(_getAllDeitiesEvent);
    on<GetTempleByDietyNameEvent>(_getTempleByDietyNameEvent);
    on<AddTempleToFavEvent>(_addTempleToFavEvent);
    on<FetchTimeSlotEvent>(_fetchTimeSlot);
    on<BookSevaEvent>(_bookSeva);
    on<BookDonation>(_bookDonation);
    on<RemoveSevaBooking>(_removeSevaBooking);
    on<GetSevaCart>(_getSevaCart);
    on<InitiatePaymentSeva>(_initiatePayment);
    on<VerifyPaymentEventSeva>(_verifyPaymentEvent);
  }

  List<Map<String, int>> donationList = [];

  _onChangeButton(ChangeButtonValue event, emit) {
    emit(ChangeButtonState(isChange: event.isChange));
  }

  _onProceedButton(ProceedButton event, emit) {
    print(event.donationModel.donationValue);
    Map<String, int> donationValue = event.donationModel.donationValue;

    bool keyExists = false;
    for (var donation in donationList) {
      if (donation.containsKey(donationValue.keys.first)) {
        donation[donationValue.keys.first] =
            donationValue[donationValue.keys.first]!;
        keyExists = true;
        break;
      }
    }

    if (!keyExists) {
      donationList.add(Map<String, int>.from(donationValue));
    }
    int totalAmount = 0;
    for (var donation in donationList) {
      totalAmount += donation.values.fold(0, (sum, value) => sum + value);
    }

    print(donationList);
    emit(ProceedButtonState(
        isChange: event.isChange,
        amount: totalAmount.toString(),
        donationList: donationList));
  }

  void _getDataBasedOnType(
    GetDataBasedOnType event,
    Emitter<SevaState> emit,
  ) async {
    emit(SevaLoadingState());
    try {
      final res = await repository.getItemsByType(itemType: event.itemType);

      print(".........ajmal......$res");
      return emit(SevaDataFetchedState(res));
    } catch (e) {
      return emit(ErrorLoadingSevaState(e.toString()));
    }
  }

  void _getTempleByItem(
    GetTempleByItem event,
    Emitter<SevaState> emit,
  ) async {
    try {
      final res = await repository.getTemplesByItemId(
        itemId: event.itemId,
        itemType: event.item,
      );
      return emit(TempleDataByItemFetchedState(templeData: res));
    } catch (e) {
      return emit(TempleDataErrorFetchingState(e.toString()));
    }
  }

  void _getSevaByTempleEvent(
    GetSevaByTempleEvent event,
    Emitter<SevaState> emit,
  ) async {
    try {
      final res = await repository.getTempleSevasByTempleId(
        templeId: event.templeId,
        item: event.item,
      );
      print("Fetched temple Data: $res"); // Print the fetched data

      return emit(TempleSevaDataLoadedState(res));
    } catch (e) {
      return emit(TempleSevaDataErrorFetchingState(e.toString()));
    }
  }

  void _getAllPrasadhamEvent(
    GetAllDietyEvent event,
    Emitter<SevaState> emit,
  ) async {
    try {
      final res = await repository.getDeityById();
      return emit(AllDeityFetchedState(res));
    } catch (e) {
      return emit(ErrorLoadingPrasadhamState(e.toString()));
    }
  }

  void _getPrasadhamByTempleEvent(
    GetPrasadhamByTempleEvent event,
    Emitter<SevaState> emit,
  ) async {
    print('on bloc');
    try {
      final res = await repository.getTemplePrasadhamsByTempleId(
        templeId: event.templeId,
        item: event.item,
      );
      return emit(TemplePrasadhamDataLoadedState(res));
    } catch (e) {
      return emit(TempleSevaDataErrorFetchingState(e.toString()));
    }
  }

  // void _getAllDonationsEvent(
  //   GetAllDonationsEvent event,
  //   Emitter<SevaState> emit,
  // ) async {
  //   try {
  //     final res = await repository.getItemsByType(itemType: event.itemType);
  //     return emit(AllDonationsFetchedState(res));
  //   } catch (e) {
  //     return emit(ErrorLoadingDonationState(e.toString()));
  //   }
  // }

  void _orderSevaEvent(
    OrderSevaEvent event,
    Emitter<SevaState> emit,
  ) async {
    emit(SevaLoadingState());
    try {
      final res = await repository.orderSeva(
        sevaId: event.sevaId,
        participants: event.participants,
        name: event.name,
        addressLine1: event.addressLine1,
        country: event.country,
        sevaDate: event.sevaDate,
        countryCode: event.countryCode,
        phoneNumber: event.phoneNumber,
      );
      if (res.code >= 200 && res.code <= 210) {
        return emit(SevaOrderSuccessState());
      }
      return emit(SevaOrderErrorState(res.message));
    } catch (e) {
      print('error ordering bloc');
      return emit(SevaOrderErrorState(e.toString()));
    }
  }

  void _orderPrasadhamEvent(
    OrderPrasadhamEvent event,
    Emitter<SevaState> emit,
  ) async {
    emit(SevaLoadingState());
    try {
      final res = await repository.orderPrasadham(
        templeId: event.templeId,
        itemName: event.itemName,
        quantity: event.quantity,
        price: event.price,
        name: event.name,
        phoneNumber: event.phoneNumber,
        addressLine1: event.addressLine1,
      );
      if (res.code >= 200 && res.code <= 210) {
        return emit(PrasadhamOrderSuccessState());
      }
      return emit(PrasadhamOrderErrorState(res.message));
    } catch (e) {
      return emit(PrasadhamOrderErrorState(e.toString()));
    }
  }

  void _getDonationByTempleEvent(
    GetDonationByTempleEvent event,
    Emitter<SevaState> emit,
  ) async {
    try {
      final res = await repository.getTempleDonationsByTempleId(
        templeId: event.templeId,
        item: event.item,
      );
      return emit(TempleDonationDataLoadedState(res));
    } catch (e) {
      return emit(TempleSevaDataErrorFetchingState(e.toString()));
    }
  }

  void _orderDonationEvent(
    OrderDonationEvent event,
    Emitter<SevaState> emit,
  ) async {
    emit(SevaLoadingState());
    try {
      final res = await repository.orderDonation(
        fullName: event.fullName,
        phoneNumber: event.phoneNumber,
        email: event.email,
        amount: event.amount,
        campaignId: event.campaignId,
      );
      if (res.code >= 200 && res.code <= 210) {
        return emit(DonationOrderSuccessState());
      }
      return emit(DonationOrderErrorState(res.message));
    } catch (e) {
      return emit(DonationOrderErrorState(e.toString()));
    }
  }

  void _getAllExploreTempleEvent(
    GetAllExploreTempleEvent event,
    Emitter<SevaState> emit,
  ) async {
    try {
      print("....deity.....bloc....${event.diety}");
      final res =
          await repository.getExploreTemples(event.id, event.type, event.diety);
      return emit(ExploreTempleDataFetchedState(res));
    } catch (e) {
      return;
    }
  }

  void _getAllTempleItemsByTempleIdEvent(
    GetAllTempleItemsByTempleIdEvent event,
    Emitter<SevaState> emit,
  ) async {
    emit(SevaLoadingState());
    try {
      final res = await repository.getAllItemsByTempleId(event.templeId);
      print("_getAllTempleItemsByTempleIdEvent print test");
      return emit(TempleWithAllItemsFetchedState(res));
    } catch (e) {
      return;
    }
  }

  void _getSingleTempleCommunityInfoEvent(
    GetSingleTempleCommunityInfoEvent event,
    Emitter<SevaState> emit,
  ) async {
    emit(SevaLoadingState());
    try {
      final res = await repository.getSingleTempleCommunityInfo(event.templeId);

      return emit(SingleTempleCommunityInfoFetchedState(res));
    } catch (e) {
      return;
    }
  }

  void _getAllDeitiesEvent(
    GetAllDeitiesEvent event,
    Emitter<SevaState> emit,
  ) async {
    try {
      final res = await repository.getAllDeities();
      return emit(AllDeitiesFetchedState(res));
    } catch (e) {
      return;
    }
  }

  void _getTempleByDietyNameEvent(
    GetTempleByDietyNameEvent event,
    Emitter<SevaState> emit,
  ) async {
    try {
      final res = await repository.getAllTemplesByDeity(event.dietyName);
      return emit(AllTempleByDeitiesNameFetchedState(res));
    } catch (e) {
      return;
    }
  }

  void _addTempleToFavEvent(
    AddTempleToFavEvent event,
    Emitter<SevaState> emit,
  ) async {
    emit(FavLoading());
    try {
      final res = await repository.addTempleToFav(event.templeId);
      return emit(TempleAddedFavState(res, int.parse(event.templeId)));
    } catch (e) {
      return emit(TempleAddedFavState(false, int.parse(event.templeId)));
    }
  }

  void _fetchTimeSlot(
    FetchTimeSlotEvent event,
    Emitter<SevaState> emit,
  ) async {
    emit(FavLoading());
    try {
      final res = await repository.fetchTimeSlot(event.templeId);
      return emit(TimeSlotState(timeSlotModel: res));
    } catch (e) {
      // return emit();
    }
  }

  void _bookSeva(
    BookSevaEvent event,
    Emitter<SevaState> emit,
  ) async {
    emit(SevaBookingLoadingState());
    try {
      final res = await repository.bookSeva(event.sevaBookingRequest);
      return emit(BookingSeveState(booked: res));
    } catch (e) {
      emit(SevaBo0kingFailureState());
    }
  }

  void _bookDonation(
    BookDonation event,
    Emitter<SevaState> emit,
  ) async {
    emit(SevaBookingLoadingState());
    try {
      final res = await repository.bookDonation(event.donationId, event.amount);
      return emit(BookingSeveState(booked: res));
    } catch (e) {
      emit(SevaBo0kingFailureState());
    }
  }

  void _removeSevaBooking(
    RemoveSevaBooking event,
    Emitter<SevaState> emit,
  ) async {
    emit(SevaBookingLoadingState());
    try {
      final res =
          await repository.removeSevaBooking(event.orderId, event.itemId);
      return emit(BookingSeveState(booked: res));
    } catch (e) {
      emit(SevaBo0kingFailureState());
    }
  }

  void _getSevaCart(
    GetSevaCart event,
    Emitter<SevaState> emit,
  ) async {
    emit(SevaBookingLoadingState());
    try {
      final res = await repository.getSevaCart(event.templeId);
      return emit(GetSevaCartState(sevaCart: res));
    } catch (e) {
      emit(SevaBo0kingFailureState());
    }
  }

  _initiatePayment(InitiatePaymentSeva event, emit) async {
    try {
      PymnetOrderDetailsModel res = await repository.initiatePayment(
          event.id, event.hundiAmount ?? 0, event.mudraUsed);
      emit(PaymentSessionSeva(data: res));
    } catch (e) {
      emit(PaymentErrorStateSeva(data: e.toString()));
    }
  }

  _verifyPaymentEvent(VerifyPaymentEventSeva event, emit) async {
    try {
      VerifyPaymentModel res = await repository.verifyPayment(event.id);
      print("Verfify payment: "+res.toString());
      emit(PaymentVerificationSevaState(data: res));
    } catch (e) {
      emit(PaymentErrorStateSeva(data: e.toString()));
    }
  }

  _getAllDonationsEvent(GetUserDonations event,emit)async{
    try {
      emit(UserDonationsLoading());
      MyDonationModel res = await repository.getAllUserDonation();
      print("Verfify payment: "+res.toString());
       emit(UserDonationsLoaded(donations:res.content ?? []));
    } catch (e) {
       emit(PaymentErrorStateSeva(data: e.toString()));
    }
  }
}

class SevaBlocSingleton {
  SevaBloc value = SevaBloc(SevaRepositoryImpl());

  static final SevaBlocSingleton _instance = SevaBlocSingleton._internal();

  static SevaBlocSingleton get instance => _instance;

  SevaBlocSingleton._internal();
}
