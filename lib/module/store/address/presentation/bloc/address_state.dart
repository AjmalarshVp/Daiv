part of 'address_bloc.dart';

sealed class AddressState extends Equatable {
  @override
  List<Object> get props => [];
}

class Initial extends AddressState {}

class ShippingAddressState extends AddressState {
  final AddressModel addresses;

  ShippingAddressState({required this.addresses});
}

class DefaultAddressState extends AddressState {
  final Address address;

  DefaultAddressState({required this.address});
}

class AddressAddedState extends AddressState {
  AddressAddedState();
}

class AddressUpdatedState extends AddressState {
  AddressUpdatedState();
}

class AddressDeletedState extends AddressState {
  AddressDeletedState();
}

class ErrorState extends AddressState {
  ErrorState();

  @override
  List<Object> get props => [Random().nextDouble()];
}

class UserCurrentLocation extends AddressState {
  final String address;
  final String pinCode;
  final String hNo;

  UserCurrentLocation({
    required this.address,
    required this.pinCode,
    required this.hNo,
  });
}

class LocationLoadingIndicator extends AddressState {}

class HideLocationLoading extends AddressState {}

final class AddressLoadingState extends AddressState {}
