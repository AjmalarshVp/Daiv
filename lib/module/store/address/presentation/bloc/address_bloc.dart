import 'dart:math';

import 'package:daiv/module/store/address/data/model/address_model.dart';
import 'package:daiv/module/store/address/domain/address_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:permission_handler/permission_handler.dart';

part 'address_event.dart';
part 'address_state.dart';

class AddressBloc extends Bloc<AddressEvent, AddressState> {
  String? initialPlace;
  String _address = '';
  late AddressRepo addressRepo;

  AddressBloc({required this.addressRepo}) : super(Initial()) {
    on<GetAllAddress>(_getAllAddress);
    on<GetDefaultAddress>(_getDefaultAddress);
    on<AddNewAddress>(_addNewAddress);
    on<UpdateAddress>(_updateAddress);
    on<DeleteAddress>(_deleteAddress);
    on<FetchCurrentLocation>(fetchUserLocation);
  }

  _getAllAddress(GetAllAddress event, Emitter<AddressState> emit) async {
    emit(AddressLoadingState());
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

  Future<void> fetchUserLocation(FetchCurrentLocation event, emit) async {
    emit(LocationLoadingIndicator());
    _address = "";
    initialPlace = "";
    // PermissionStatus status = await Permission.location.request();
    // if (status == PermissionStatus.granted) {
    //   try {
    //     Position position = await Geolocator.getCurrentPosition(
    //         desiredAccuracy: LocationAccuracy.high);
    //     List<Placemark> placemarks = await placemarkFromCoordinates(
    //         position.latitude, position.longitude);
    //
    //     initialPlace = placemarks.isNotEmpty
    //         ? "No #${placemarks[0].subThoroughfare}"
    //         : 'No address available';
    //     if (placemarks.isNotEmpty && placemarks[0].subLocality != null) {
    //       _address +=
    //           '${placemarks[0].thoroughfare} ${placemarks[0].subLocality} ${placemarks[0].locality},';
    //     }
    //
    //     emit(UserCurrentLocation(
    //         address: _address,
    //         pinCode: placemarks[0].postalCode ??
    //             placemarks[1].postalCode ??
    //             placemarks[2].postalCode ??
    //             "",
    //         hNo: initialPlace ?? ""));
    //   } catch (e) {
    //     emit(HideLocationLoading());
    //   }
    // } else {
    //   // emit(UserLocationPermission());
    // }
  }
}
