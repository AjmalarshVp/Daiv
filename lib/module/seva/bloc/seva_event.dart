part of 'seva_bloc.dart';

sealed class SevaEvent {}

class ChangeButtonValue extends SevaEvent {
  final bool isChange;

  ChangeButtonValue({
    required this.isChange,
  });
}

class ProceedButton extends SevaEvent {
  final bool isChange;
  final String amount;
  final DonationModel donationModel;

  ProceedButton(
      {required this.isChange,
      required this.amount,
      required this.donationModel});
}

final class GetDataBasedOnType extends SevaEvent {
  final String itemType;

  GetDataBasedOnType(this.itemType);
}

final class GetTempleByItem extends SevaEvent {
  final String item;
  final String itemId;

  GetTempleByItem({required this.item, required this.itemId});
}

final class GetSevaByTempleEvent extends SevaEvent {
  final String templeId;
  final String item;

  GetSevaByTempleEvent({required this.templeId, required this.item});
}

final class GetAllDietyEvent extends SevaEvent {
  GetAllDietyEvent();
}

final class GetPrasadhamByTempleEvent extends SevaEvent {
  final String templeId;
  final String item;

  GetPrasadhamByTempleEvent({required this.templeId, required this.item});
}

final class GetAllDonationsEvent extends SevaEvent {
  final String itemType;

  GetAllDonationsEvent(this.itemType);
}

final class OrderSevaEvent extends SevaEvent {
  final String sevaId;
  final List<CheckOutAddressModel> participants;
  final String name;
  final String addressLine1;
  final String country;
  final String sevaDate;
  final String countryCode;
  final String phoneNumber;

  OrderSevaEvent({
    required this.sevaId,
    required this.participants,
    required this.name,
    required this.addressLine1,
    required this.country,
    required this.sevaDate,
    required this.countryCode,
    required this.phoneNumber,
  });
}

final class OrderPrasadhamEvent extends SevaEvent {
  final String templeId;
  final String itemName;
  final String quantity;
  final String price;
  final String name;
  final String phoneNumber;
  final String addressLine1;

  OrderPrasadhamEvent({
    required this.templeId,
    required this.itemName,
    required this.quantity,
    required this.price,
    required this.name,
    required this.phoneNumber,
    required this.addressLine1,
  });
}

final class OrderDonationEvent extends SevaEvent {
  final String fullName;
  final String phoneNumber;
  final String email;
  final double amount;
  final String campaignId;

  OrderDonationEvent({
    required this.fullName,
    required this.phoneNumber,
    required this.email,
    required this.amount,
    required this.campaignId,
  });
}

final class GetDonationByTempleEvent extends SevaEvent {
  final String templeId;
  final String item;

  GetDonationByTempleEvent({required this.templeId, required this.item});
}

final class GetAllExploreTempleEvent extends SevaEvent {
  final int? id;
  final String? type;
  final String? diety;

  GetAllExploreTempleEvent({this.type, this.id, this.diety});
}

final class GetAllTempleItemsByTempleIdEvent extends SevaEvent {
  final String templeId;

  GetAllTempleItemsByTempleIdEvent(this.templeId);
}

final class GetSingleTempleCommunityInfoEvent extends SevaEvent {
  final String templeId;

  GetSingleTempleCommunityInfoEvent(this.templeId);
}

final class GetAllDeitiesEvent extends SevaEvent {}

final class GetTempleByDietyNameEvent extends SevaEvent {
  final String dietyName;

  GetTempleByDietyNameEvent(this.dietyName);
}

final class AddTempleToFavEvent extends SevaEvent {
  final String templeId;

  AddTempleToFavEvent(this.templeId);
}

class FetchTimeSlotEvent extends SevaEvent {
  final int templeId;

  FetchTimeSlotEvent({required this.templeId});
}

class BookSevaEvent extends SevaEvent {
  final SevaBookingRequest sevaBookingRequest;

  BookSevaEvent({required this.sevaBookingRequest});
}

class BookDonation extends SevaEvent {
  final int donationId;
  final double amount;

  BookDonation({required this.amount, required this.donationId});
}

class RemoveSevaBooking extends SevaEvent {
  final int orderId;
  final int itemId;

  RemoveSevaBooking({required this.orderId, required this.itemId});
}

class GetSevaCart extends SevaEvent {
  final int templeId;

  GetSevaCart({required this.templeId});
}

class InitiatePaymentSeva extends SevaEvent {
  final int id;
  final int? hundiAmount;
  final bool mudraUsed;

  InitiatePaymentSeva(
      {required this.id, this.hundiAmount, required this.mudraUsed});
}

class VerifyPaymentEventSeva extends SevaEvent {
  final String id;

  VerifyPaymentEventSeva({required this.id});
}

class GetUserDonations extends SevaEvent {}