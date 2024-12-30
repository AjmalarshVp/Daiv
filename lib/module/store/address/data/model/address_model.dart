class AddressModel {
  List<Address> addresses;

  AddressModel({
    required this.addresses,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      addresses: (json['addresses'] as List<dynamic>)
          .map((address) => Address.fromJson(address))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'addresses': addresses,
    };
  }
}

class Address {
  int addressId;
  String name;
  String phoneNumber;
  String addressLine1;
  String addressLine2;
  String city;
  String state;
  String country;
  String pinCode;
  bool isDefault;

  Address({
    required this.addressId,
    required this.name,
    required this.phoneNumber,
    required this.addressLine1,
    required this.addressLine2,
    required this.city,
    required this.state,
    required this.country,
    required this.pinCode,
    required this.isDefault,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      addressId: json['addressId'],
      name: json['name'],
      phoneNumber: json['phoneNumber'],
      addressLine1: json['addressLine1'],
      addressLine2: json['addressLine2'],
      city: json['city'],
      state: json['state'],
      country: json['country'],
      pinCode: json['pinCode'],
      isDefault: json['isDefault'] ?? false,
    );
  }
}

class AddAddress {
  String name;
  String phoneNumber;
  String addressLine1;
  String addressLine2;
  String city;
  String state;
  String country;
  String pinCode;
  bool isDefault;

  AddAddress({
    required this.name,
    required this.phoneNumber,
    required this.addressLine1,
    required this.addressLine2,
    required this.city,
    required this.state,
    required this.country,
    required this.pinCode,
    required this.isDefault,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phoneNumber': phoneNumber,
      'addressLine1': addressLine1,
      'addressLine2': addressLine2,
      'city': city,
      'state': state,
      'country': country,
      'pinCode': pinCode,
      'isDefault': isDefault,
    };
  }
}
