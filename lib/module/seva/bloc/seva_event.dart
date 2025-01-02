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

final class GetAllPrasadhamEvent extends SevaEvent{
  final String itemType;

  GetAllPrasadhamEvent(this.itemType);
}

final class GetPrasadhamByTempleEvent extends SevaEvent {
  final String templeId;
  final String item;

  GetPrasadhamByTempleEvent({required this.templeId, required this.item});
}

final class GetAllDonationsEvent extends SevaEvent{
  final String itemType;

  GetAllDonationsEvent(this.itemType);
}