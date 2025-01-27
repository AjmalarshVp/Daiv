import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/store/address/data/model/address_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

import 'address_repo.dart';

class AddressRepoImpl extends AddressRepo {
  final NetworkService networkService = NetworkService();

  @override
  Future<bool> addNewAddress(AddAddress address) async {
    NetworkResponseModel response = await networkService.post(
      endpoint: ApiEndPoints.addNewAddress,
      data: address.toJson(),
    );
    if (response.error) {
      throw response;
    }
    if (response.code == 201) {
      return true;
    } else {
      return false;
    }
  }

  @override
  Future<bool> deleteAddress(String id) async {
    NetworkResponseModel response = await networkService.delete(
      endpoint: '${ApiEndPoints.deleteAddress}/$id',
    );
    if (response.error) {
      throw response;
    }
    if (response.code == 204) {
      return true;
    } else {
      return false;
    }
  }

  @override
  Future<AddressModel> getAllAddress() async {
    NetworkResponseModel response = await networkService.get(
      endpoint: ApiEndPoints.getAllAddress,
    );
    if (response.error) {
      throw response;
    }
    print("ajmllllllllll");
    AddressModel addressModel = AddressModel.fromJson(response.body);
    print("ajmllllllllll");
    print(addressModel);

    return AddressModel.fromJson(response.body);
  }

  @override
  Future<bool> updateAddress(String id, AddAddress address) async {
    NetworkResponseModel response = await networkService.put(
      endpoint: '${ApiEndPoints.updateAddress}/$id',
      data: address.toJson(),
    );
    if (response.error) {
      throw response;
    }

    if (response.code == 200) {
      return true;
    } else {
      return false;
    }
  }
}
