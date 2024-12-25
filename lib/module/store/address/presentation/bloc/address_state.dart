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
}
