
class PujariBookedModel {
  int? bookingId;
  PurohitDetails? purohitDetails;
  String? samagriList;
  String? address;
  double? price;
  double? tax;
  double? mudraSavings;
  double? platformFee;
  double? totalAmount;

  PujariBookedModel({
    this.bookingId,
    this.purohitDetails,
    this.samagriList,
    this.address,
    this.price,
    this.tax,
    this.mudraSavings,
    this.platformFee,
    this.totalAmount,
  });

  factory PujariBookedModel.fromJson(Map<String, dynamic> json) => PujariBookedModel(
    bookingId: json["bookingId"],
    purohitDetails: json["purohitDetails"] == null ? null : PurohitDetails.fromJson(json["purohitDetails"]),
    samagriList: json["samagriList"],
    address: json["address"],
    price: json["price"],
    tax: json["tax"],
    mudraSavings: json["mudraSavings"],
    platformFee: json["platformFee"],
    totalAmount: json["totalAmount"],
  );

  Map<String, dynamic> toJson() => {
    "bookingId": bookingId,
    "purohitDetails": purohitDetails?.toJson(),
    "samagriList": samagriList,
    "address": address,
    "price": price,
    "tax": tax,
    "mudraSavings": mudraSavings,
    "platformFee": platformFee,
    "totalAmount": totalAmount,
  };
}

class PurohitDetails {
  int? purohitId;
  String? profilePictureUrl;
  String? name;
  String? samagriStatus;
  DateTime? bookingDate;
  String? bookingTime;
  String? mode;
  String? pujaName;

  PurohitDetails({
    this.purohitId,
    this.profilePictureUrl,
    this.name,
    this.samagriStatus,
    this.bookingDate,
    this.bookingTime,
    this.mode,
    this.pujaName,
  });

  factory PurohitDetails.fromJson(Map<String, dynamic> json) => PurohitDetails(
    purohitId: json["purohitId"],
    profilePictureUrl: json["profilePictureUrl"],
    name: json["name"],
    samagriStatus: json["samagriStatus"],
    bookingDate: json["bookingDate"] == null ? null : DateTime.parse(json["bookingDate"]),
    bookingTime: json["bookingTime"],
    mode: json["mode"],
    pujaName: json["pujaName"],
  );

  Map<String, dynamic> toJson() => {
    "purohitId": purohitId,
    "profilePictureUrl": profilePictureUrl,
    "name": name,
    "samagriStatus": samagriStatus,
    "bookingDate": "${bookingDate!.year.toString().padLeft(4, '0')}-${bookingDate!.month.toString().padLeft(2, '0')}-${bookingDate!.day.toString().padLeft(2, '0')}",
    "bookingTime": bookingTime,
    "mode": mode,
    "pujaName": pujaName,
  };
}
