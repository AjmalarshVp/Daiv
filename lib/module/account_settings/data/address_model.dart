class AddressModel {
  final String name;
  final bool isDefault;
  final String address;
  final String district;
  final int pinCode;
  final String mobileNo;

  AddressModel({
    required this.name,
    this.isDefault = false,
    required this.address,
    required this.district,
    required this.pinCode,
    required this.mobileNo,
  });
}
