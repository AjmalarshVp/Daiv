// To parse this JSON data, do
//
//     final getPujariCart = getPujariCartFromJson(jsonString);

import 'dart:convert';

GetPujariCart getPujariCartFromJson(String str) => GetPujariCart.fromJson(json.decode(str));

String getPujariCartToJson(GetPujariCart data) => json.encode(data.toJson());

class GetPujariCart {
  final int? purohitId;
  final String? purohitName;
  final String? profileImage;
  final double? price;
  final String? samagriStatus;
  final DateTime? date;
  final String? time;
  final String? availabilityMode;
  final String? orderId;
  final String? sessionId;
  final int? selectedPujaId;
  final String? pujaName;
  final DefaultAddress? defaultAddress;
  final double? savingsUsingMudras;
  final double? platformFee;
  final double? totalAmount;

  GetPujariCart({
    this.purohitId,
    this.purohitName,
    this.profileImage,
    this.price,
    this.samagriStatus,
    this.date,
    this.time,
    this.availabilityMode,
    this.selectedPujaId,
    this.pujaName,
    this.defaultAddress,
    this.savingsUsingMudras,
    this.platformFee,
    this.totalAmount,
    this.orderId,
    this.sessionId,
  });

  factory GetPujariCart.fromJson(Map<String, dynamic> json) => GetPujariCart(
    purohitId: json["purohitId"],
    purohitName: json["purohitName"],
    profileImage: json["profileImage"],
    orderId: json["orderId"],
    sessionId: json["sessionId"],
    price: json["price"].toDouble(),
    samagriStatus: json["samagriStatus"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    time: json["time"],
    availabilityMode: json["availabilityMode"],
    selectedPujaId: json["selectedPujaId"],
    pujaName: json["pujaName"],
    defaultAddress: json["defaultAddress"] == null ? null : DefaultAddress.fromJson(json["defaultAddress"]),
    savingsUsingMudras: json["savingsUsingMudras"],
    platformFee: json["platformFee"],
    totalAmount: json["totalAmount"],
  );

  Map<String, dynamic> toJson() => {
    "purohitId": purohitId,
    "purohitName": purohitName,
    "profileImage": profileImage,
    "price": price,
    "samagriStatus": samagriStatus,
    "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
    "time": time,
    "availabilityMode": availabilityMode,
    "selectedPujaId": selectedPujaId,
    "pujaName": pujaName,
    "defaultAddress": defaultAddress?.toJson(),
        "savingsUsingMudras": savingsUsingMudras,
        "platformFee": platformFee,
        "totalAmount": totalAmount,
      };
}

class DefaultAddress {
  final int? addressId;
  final String? name;
  final String? phoneNumber;
  final String? addressLine1;
  final String? addressLine2;
  final String? city;
  final String? state;
  final String? country;
  final String? pinCode;
  final bool? defaultAddressDefault;

  DefaultAddress({
    this.addressId,
    this.name,
    this.phoneNumber,
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.state,
    this.country,
    this.pinCode,
    this.defaultAddressDefault,
  });

  factory DefaultAddress.fromJson(Map<String, dynamic> json) => DefaultAddress(
    addressId: json["addressId"],
    name: json["name"],
    phoneNumber: json["phoneNumber"],
    addressLine1: json["addressLine1"],
    addressLine2: json["addressLine2"],
    city: json["city"],
    state: json["state"],
    country: json["country"],
    pinCode: json["pinCode"],
    defaultAddressDefault: json["default"],
  );

  Map<String, dynamic> toJson() => {
    "addressId": addressId,
    "name": name,
    "phoneNumber": phoneNumber,
    "addressLine1": addressLine1,
    "addressLine2": addressLine2,
    "city": city,
    "state": state,
    "country": country,
    "pinCode": pinCode,
    "default": defaultAddressDefault,
  };
}
