part of 'address_bloc.dart';

sealed class AddressEvent {
  AddressEvent();
}

class GetAllAddress extends AddressEvent {
  GetAllAddress();
}

class GetDefaultAddress extends AddressEvent {
  GetDefaultAddress();
}

class AddNewAddress extends AddressEvent {
  final AddAddress address;

  AddNewAddress({required this.address});
}

class UpdateAddress extends AddressEvent {
  final String id;
  final AddAddress address;

  UpdateAddress({required this.id, required this.address});
}

class DeleteAddress extends AddressEvent {
  final String id;

  DeleteAddress({required this.id});
}

class FetchCurrentLocation extends AddressEvent {}

