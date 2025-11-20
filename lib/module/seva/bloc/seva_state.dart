part of 'seva_bloc.dart';

sealed class SevaState {}

final class SevaInitial extends SevaState {}

final class SevaLoadingState extends SevaState {}

final class ChangeButtonState extends SevaState {
  final bool isChange;

  ChangeButtonState({required this.isChange});
}

final class ProceedButtonState extends SevaState {
  final bool isChange;
  final String amount;
  final List<Map<String, int>> donationList;

  ProceedButtonState(
      {required this.isChange,
      required this.amount,
      required this.donationList});
}

final class SevaDataFetchedState extends SevaState {
  final GetTempleById sevaRes;

  SevaDataFetchedState(this.sevaRes);
}

final class ErrorLoadingSevaState extends SevaState {
  final String error;

  ErrorLoadingSevaState(this.error);
}

final class TempleDataByItemFetchedState extends SevaState {
  final AvailableTypeTempleModel templeData;

  TempleDataByItemFetchedState({required this.templeData});
}

final class TempleDataErrorFetchingState extends SevaState {
  final String error;

  TempleDataErrorFetchingState(this.error);
}

final class TempleSevaDataLoadedState extends SevaState {
  final TempleWithSevasModel templeData;

  TempleSevaDataLoadedState(this.templeData);
}

final class TemplePrasadhamDataLoadedState extends SevaState {
  final TempleWithPrasadhamsModel prasadhams;

  TemplePrasadhamDataLoadedState(this.prasadhams);
}

final class TempleSevaDataErrorFetchingState extends SevaState {
  final String error;

  TempleSevaDataErrorFetchingState(this.error);
}

final class AllDeityFetchedState extends SevaState {
  final GetDietyByid diety;

  AllDeityFetchedState(this.diety);
}

final class ErrorLoadingPrasadhamState extends SevaState {
  final String error;

  ErrorLoadingPrasadhamState(this.error);
}

// final class AllDonationsFetchedState extends SevaState {
//   final seva.SevaModel sevaRes;
//
//   AllDonationsFetchedState(this.sevaRes);
// }

final class ErrorLoadingDonationState extends SevaState {
  final String error;

  ErrorLoadingDonationState(this.error);
}

final class SevaOrderSuccessState extends SevaState {}

final class SevaOrderErrorState extends SevaState {
  final String error;

  SevaOrderErrorState(this.error);
}

final class PrasadhamOrderSuccessState extends SevaState {}

final class PrasadhamOrderErrorState extends SevaState {
  final String error;

  PrasadhamOrderErrorState(this.error);
}

final class TempleDonationDataLoadedState extends SevaState {
  final TempleWithDonationsModel data;

  TempleDonationDataLoadedState(this.data);
}

final class TempleDonationDataErrorFetchingState extends SevaState {
  final String error;

  TempleDonationDataErrorFetchingState(this.error);
}

final class DonationOrderSuccessState extends SevaState {}

final class DonationOrderErrorState extends SevaState {
  final String error;

  DonationOrderErrorState(this.error);
}

final class ExploreTempleDataFetchedState extends SevaState {
  final TempleExploreModel templeExplores;

  ExploreTempleDataFetchedState(this.templeExplores);
}

final class TempleWithAllItemsFetchedState extends SevaState {
  final ExploreTempleDataWithAllItems data;

  TempleWithAllItemsFetchedState(this.data);
}

final class SingleTempleCommunityInfoFetchedState extends SevaState {
  final SingleTempleCommunityInfoModel data;

  SingleTempleCommunityInfoFetchedState(this.data);
}

final class AllDeitiesFetchedState extends SevaState {
  final AllDeityModel allDeities;

  AllDeitiesFetchedState(this.allDeities);
}

final class AllTempleByDeitiesNameFetchedState extends SevaState {
  final TempleDataByDeityModel templeData;

  AllTempleByDeitiesNameFetchedState(this.templeData);
}

final class TempleAddedFavState extends SevaState {
  final bool isAdded;
  final int id;

  TempleAddedFavState(this.isAdded, this.id);
}

final class FavLoading extends SevaState {}

final class TimeSlotState extends SevaState {
  final TimeSlotModel timeSlotModel;

  TimeSlotState({required this.timeSlotModel});
}

class BookingSeveState extends SevaState {
  final bool booked;

  BookingSeveState({required this.booked});
}

class SevaBookingLoadingState extends SevaState {}

class SevaBo0kingSuccessState extends SevaState {}

class SevaBo0kingFailureState extends SevaState {}

class SevaRemovedState extends SevaState {}

class GetSevaCartState extends SevaState {
  final SevaCart sevaCart;

  GetSevaCartState({required this.sevaCart});
}

class PaymentSessionSeva extends SevaState {
  final PymnetOrderDetailsModel data;

  PaymentSessionSeva({required this.data});
}

class PaymentErrorStateSeva extends SevaState {
  final String data;

  PaymentErrorStateSeva({required this.data});
}

class PaymentVerificationSevaState extends SevaState {
  final VerifyPaymentModel data;

  PaymentVerificationSevaState({required this.data});

  @override
  List<Object> get props => [Random().nextDouble()];
}


class UserDonationsLoaded extends SevaState {
  final List<Donations> donations;

  UserDonationsLoaded({required this.donations});
}
class UserDonationsLoading extends SevaState {}