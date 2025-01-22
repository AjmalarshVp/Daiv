import 'package:daiv/module/store/address/data/model/address_model.dart';
import 'package:daiv/module/store/address/domain/address_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'address_event.dart';
part 'address_state.dart';

class AddressBloc extends Bloc<AddressEvent, AddressState> {
  late AddressRepo addressRepo;
  AddressBloc({required this.addressRepo}) : super(Initial()) {
    on<GetAllAddress>(_getAllAddress);
    on<GetDefaultAddress>(_getDefaultAddress);
    on<AddNewAddress>(_addNewAddress);
    on<UpdateAddress>(_updateAddress);
    on<DeleteAddress>(_deleteAddress);
  }

  _getAllAddress(GetAllAddress event, Emitter<AddressState> emit) async {
    try {
      AddressModel addresses = await addressRepo.getAllAddress();
      emit(ShippingAddressState(addresses: addresses));
    } catch (e) {
      emit(ErrorState());
    }
  }

  _getDefaultAddress(
      GetDefaultAddress event, Emitter<AddressState> emit) async {
    try {
      AddressModel response = await addressRepo.getAllAddress();
      Address defaultAddress = response.addresses.firstWhere(
          (address) => address.isDefault,
          orElse: () => response.addresses.first);
      emit(DefaultAddressState(address: defaultAddress));
    } catch (e) {
      emit(ErrorState());
    }
  }

  _addNewAddress(AddNewAddress event, Emitter<AddressState> emit) async {
    try {
      bool isAdded = await addressRepo.addNewAddress(event.address);
      if (isAdded) {
        emit(AddressAddedState());
      } else {
        emit(ErrorState());
      }
    } catch (e) {
      emit(ErrorState());
    }
  }

  _updateAddress(UpdateAddress event, Emitter<AddressState> emit) async {
    try {
      bool isAdded = await addressRepo.updateAddress(event.id, event.address);
      if (isAdded) {
        emit(AddressUpdatedState());
      } else {
        emit(ErrorState());
      }
    } catch (e) {
      emit(ErrorState());
    }
  }

  _deleteAddress(DeleteAddress event, Emitter<AddressState> emit) async {
    try {
      bool isAdded = await addressRepo.deleteAddress(event.id);
      if (isAdded) {
        emit(AddressDeletedState());
      } else {
        emit(ErrorState());
      }
    } catch (e) {
      emit(ErrorState());
    }
  }
}
