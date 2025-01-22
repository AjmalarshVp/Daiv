import 'package:daiv/module/store/address/data/model/address_model.dart';

abstract class AddressRepo {
  Future<bool> addNewAddress(AddAddress address);
  Future<AddressModel> getAllAddress();
  Future<bool> updateAddress(String id, AddAddress address);
  Future<bool> deleteAddress(String id);
}
