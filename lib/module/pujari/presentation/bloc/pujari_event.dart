part of 'pujari_bloc.dart';

sealed class PujariEvent {
  const PujariEvent();
}

class GetAllPujariCategory extends PujariEvent {}

class GetPujariSubCategory extends PujariEvent {
  final int id;

  GetPujariSubCategory({required this.id});
}

class GetSubCategoryDetail extends PujariEvent {
  final int id;

  GetSubCategoryDetail({required this.id});
}

class GetAllOptions extends PujariEvent {
  GetAllOptions();
}

class GetFilteredPujari extends PujariEvent {
  final String? caste;
  final String? mode;
  final String? state;
  final String? date;
  final int? subCategoryId;

  GetFilteredPujari(
      {this.caste, this.mode, this.state, this.date, this.subCategoryId});
}

class AddToPujariCart extends PujariEvent {
  final BookingRequest requestModel;

  AddToPujariCart({required this.requestModel});
}

class BookingPujaEvent extends PujariEvent {
  final BookingPooja bookingPuja;

  BookingPujaEvent({required this.bookingPuja});
}

class PujariFavOnTap extends PujariEvent {
  final int purohitId;

  PujariFavOnTap({
    required this.purohitId,
  });
}

class PujaFavOnTap extends PujariEvent {
  final int pujaId;

  PujaFavOnTap({
    required this.pujaId,
  });
}

class InitiatePaymentPuja extends PujariEvent {
  final int id;
  final int? hundiAmount;
  final bool mudraUsed;

  InitiatePaymentPuja(
      {required this.id, this.hundiAmount, required this.mudraUsed});
}

class VerifyPaymentEventPuja extends PujariEvent {
  final String id;

  VerifyPaymentEventPuja({required this.id});
}
